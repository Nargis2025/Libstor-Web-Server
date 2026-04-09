# 🚀 Libstor Deployment Guide

## 📌 Step 1: Install Required Packages

### For CentOS / RHEL

```
yum update -y
yum install httpd mariadb-server git -y
```

### For Ubuntu

```
apt update
apt install apache2 mariadb-server git -y
```

---

## 📌 Step 2: Start Services

```
systemctl start httpd
systemctl start mariadb
systemctl enable httpd
systemctl enable mariadb
```

---

## 📌 Step 3: Configure Database

```
mysql_secure_installation
mysql -u root -p
```

Import schema:

```
mysql -u root -p < database/schema.sql
```

---

## 📌 Step 4: Configure Web Server

Copy configuration files:

```
cp nginx/libstor.conf /etc/nginx/conf.d/
cp ssl/libstor-ssl.conf /etc/nginx/
```

Restart server:

```
systemctl restart nginx
```

---

## 📌 Step 5: Setup Rclone

```
rclone config
```

Test:

```
rclone ls onedrive:
```

---

## 📌 Step 6: Setup Backup Cron Job

```
crontab -e
```

Example:

```
0 2 * * * /bin/bash /path/to/libstor/scripts/backup.sh
```

---

## 📌 Step 7: Verify

* Access web server
* Check database connection
* Confirm backup file creation
* Confirm rclone sync

---

## ✅ Done!

Your Libstor server is now fully deployed.
