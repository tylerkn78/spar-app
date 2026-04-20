# SPAR — Boxing Rotation Timer

A locally-hosted web app for managing boxing sparring rotations with a built-in timer.

## Features

- Fixed roster: Paul, Tony, Jerry, Robert, Tyler — uncheck anyone absent
- Paul always sits out first when all 5 are present
- Randomized matchups each session
- 3 cycles when all 5 are present; 4 cycles for fewer fighters
- 2-minute spar rounds / 1-minute breaks with buzzer
- Break screen shows upcoming matchups prominently

---

## Setup (Ubuntu)

### 1. Install git if needed

```bash
sudo apt-get install -y git
```

### 2. Clone the repo

```bash
git clone https://github.com/YOUR_USERNAME/spar-app.git
cd spar-app
```

### 3. Run the deploy script

```bash
sudo bash deploy.sh
```

That's it. The app will be available at your machine's local IP address on port 80.

---

## Updating

```bash
git pull
sudo bash deploy.sh
```

---

## Accessing the App

- On the same machine: `http://localhost`
- From another device on the same network: `http://<ubuntu-machine-ip>`
  - Find your IP with: `hostname -I`

---

## Project Structure

```
spar-app/
├── index.html        # The entire app (single file)
├── nginx/
│   └── spar.conf     # Nginx server config
├── deploy.sh         # Setup and update script
└── README.md
```

---

## Requirements

- Ubuntu (20.04, 22.04, or 24.04)
- nginx (installed automatically by deploy.sh)
- A browser on the local network to view the app
