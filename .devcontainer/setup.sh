#!/usr/bin/env bash
# Brings DVWA up and auto-seeds its database so students never touch the
# "Create / Reset Database" page. Runs on every codespace start; seeding
# only happens when the users table isn't there yet, so restarts keep progress.
set -u
cd "$(dirname "$0")/.."

echo "[setup] starting containers..."
docker compose up -d

DVWA="http://localhost:4280"

echo "[setup] waiting for the web server..."
for i in $(seq 1 90); do
  curl -fsS "$DVWA/login.php" >/dev/null 2>&1 && break
  sleep 2
done

# DVWA pins its session cookie to the Host it sees, which behind the Codespaces
# HTTPS proxy is "localhost" -- so a real browser on *.app.github.dev rejects the
# cookie and every login silently bounces back to the login page. Make the cookie
# host-only (domain = null) so it's valid on whatever host the browser used.
echo "[setup] patching session cookie domain for proxy access..."
for i in $(seq 1 30); do
  if docker compose exec -T dvwa sed -i "s/parse_url(\$_SERVER\['HTTP_HOST'\], PHP_URL_HOST)/null/" /var/www/html/dvwa/includes/dvwaPage.inc.php 2>/dev/null; then
    break
  fi
  sleep 2
done

echo "[setup] waiting for the database..."
for i in $(seq 1 90); do
  docker compose exec -T db sh -lc 'mariadb -uroot -pdvwa -e "SELECT 1" dvwa' >/dev/null 2>&1 && break
  sleep 2
done

# Already seeded? Then leave it alone (don't wipe a student's progress on restart).
if docker compose exec -T db sh -lc 'mariadb -uroot -pdvwa dvwa -e "SELECT 1 FROM users LIMIT 1"' >/dev/null 2>&1; then
  echo "[setup] database already seeded - ready."
  exit 0
fi

echo "[setup] seeding the database (one time)..."
JAR="$(mktemp)"
for i in $(seq 1 10); do
  TOKEN="$(curl -s -c "$JAR" "$DVWA/setup.php" | grep -oiP "name=.user_token. value=.\K[0-9a-f]{32}" | head -1)"
  [ -n "$TOKEN" ] && curl -s -b "$JAR" -c "$JAR" \
    --data "create_db=Create+%2F+Reset+Database&user_token=$TOKEN" \
    "$DVWA/setup.php" -o /dev/null
  if docker compose exec -T db sh -lc 'mariadb -uroot -pdvwa dvwa -e "SELECT 1 FROM users LIMIT 1"' >/dev/null 2>&1; then
    echo "[setup] done - log in with admin / password."
    exit 0
  fi
  sleep 3
done

echo "[setup] WARNING: could not seed automatically; open /setup.php and click Create / Reset Database."
exit 0
