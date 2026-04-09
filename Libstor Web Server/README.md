# 🚀 Libstor Web Server

## 📌 Overview

Libstor is a custom-built web server environment designed for hosting, automation, and backup management.
It includes web server configuration, database integration, SSL setup, and automated backup with cloud sync.

---

## ⚙️ Features

* 🌐 Web Server (Apache/Nginx)
* 🔐 SSL Configuration (HTTPS support)
* 🗄️ MariaDB Database Integration
* 🔄 Automated Backup (Cron Jobs)
* ☁️ Cloud Backup using Rclone (OneDrive)
* 🛠️ Custom Scripts for Maintenance & Restore

---

## 🏗️ System Architecture

* Web Server: Apache / Nginx
* Database: MariaDB
* Backup: Shell Script + Cron
* Cloud Sync: Rclone (OneDrive)

---

## 📂 Project Structure

```
libstor/
├── README.md
├── setup.sh
├── nginx/
│   └── libstor.conf
├── apache/
│   └── httpd.conf
├── ssl/
│   └── libstor-ssl.conf
├── scripts/
│   ├── backup.sh
│   ├── restore.sh
├── database/
│   └── schema.sql
├── .env.example
├── .gitignore
└── docs/
    └── deployment.md
```

---

## 🚀 Installation Guide

### 1. Clone Repository

```
git clone https://github.com/Nargis2025/libstor.git
cd libstor
```

### 2. Run Setup Script

```
bash setup.sh
```

---

## 🛠️ Requirements

* Linux Server (CentOS / Ubuntu)
* Apache or Nginx
* MariaDB
* Rclone

---

## 🔄 Backup System

* Automated via cron job
* Stores compressed backups
* Syncs to OneDrive using rclone

---

## 🔐 Security Notes

* Do NOT upload real credentials
* Use `.env` file for sensitive data
* Keep SSL private keys secure

---

## 📖 Documentation

See `/docs/deployment.md` for full setup instructions.

---

## 👩‍💻 Author

Nargis Barvin
