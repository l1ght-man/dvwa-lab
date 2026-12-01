# DVWA — Web Exploitation Lab

**Damn Vulnerable Web Application**, running in your browser. **Nothing to install.**

![What happens when you open the link](docs/boot.gif)

---

## Get started — 3 minutes

1. **Make a free GitHub account** → https://github.com/signup
2. **Open this link** → https://codespaces.new/l1ght-man/dvwa-lab
3. **Wait ~2–3 minutes.** DVWA opens in a new tab.
4. **Log in:** username `admin`, password `password`
5. Click **Create / Reset Database** at the bottom of the setup page, then log in again.
6. Open **DVWA Security**, set the level to **Low**, Submit. Now pick a module on the left and hack it.

Your copy is private to you and separate from everyone else's.

### Step 1 — Click "Create codespace"

![Create codespace screen](docs/01-create.png)

### Step 2 — Let it build (~2–3 min)

Nothing to do but wait.

![Codespace building](docs/02-building.png)

### Step 3 — Log in with `admin` / `password`

![DVWA login](docs/03-login.png)

### Step 4 — Click "Create / Reset Database"

One-time setup. Then log back in.

![Create / Reset Database](docs/04-setup.png)

### Step 5 — Pick a module and hack it

Set **DVWA Security → Low** first, then work through SQL Injection, XSS, File Upload, Brute Force, and the rest.

![DVWA modules](docs/05-module.png)

---

## Attacking from Burp / Kali (optional)

To hit DVWA with **Burp** or **sqlmap** from Kali, give it a public URL: in the codespace open the **Ports** tab → right-click **DVWA (4280)** → **Port Visibility → Public** → copy the URL and point your tools at it.

![Make the port public](docs/06-port-public.png)

> Skip this and the URL asks for a GitHub login. Making it **Public** is what lets Kali reach it.

---

## When you're done — delete it

So it doesn't eat your free hours. Go to **https://github.com/codespaces**, click the **…** next to your codespace, and choose **Delete**.

![Delete the codespace](docs/07-delete.png)
