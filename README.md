# 📊 Server Monitoring with Email Alerts

## 📌 Overview
- This project monitors Disk, Memory, and CPU usage on a Linux server.

## 🛠 Prerequisites

- Ubuntu / Linux server
- Internet access
- Gmail account (with App Password enabled)
- Google account with 2-Step Verification enabled
---

## 🔧 Step 1: Install Required Packages

```bash
sudo apt-get update
sudo apt install postfix mailutils libsasl2-modules -y
```
During Postfix Setup:
- Select: Internet Site
- System mail name: press Enter
---

## 🔐 Step 2: Create Gmail App Password (VERY IMPORTANT) 
Gmail does not allow normal passwords for SMTP.
You must create an App Password. 
Steps:
1) Go to Google Account
2) Open Security
3) Enable 2-Step Verification (if not already enabled)
4) Go to App Passwords
5) Select:
  - App → Mail
  - Device → Other (Linux Server)
6) Click Generate
7) Copy the 16-character App Password
- 📌 Save this password — it will be used in Postfix configuration.

## 📧 Step 3: Configure Gmail SMTP (Postfix)
```bash
sudo vim /etc/postfix/main.cf
```
Add at the End like this : 
```bash
relayhost = [smtp.gmail.com]:587
smtp_use_tls = yes
smtp_sasl_auth_enable = yes
smtp_sasl_security_options = noanonymous
smtp_sasl_password_maps = hash:/etc/postfix/sasl_passwd
smtp_tls_CAfile = /etc/ssl/certs/ca-certificates.crt
```
---

![📸 Configure Gmail SMTP](screenshots/configure-gmail-smtp.png)

## 🔐 Step 4: Add Gmail Credentials
Create file:

```bash
sudo vim /etc/postfix/sasl_passwd
```
Add:
```bash
[smtp.gmail.com]:587 your_email@gmail.com:APP_PASSWORD 
```
📌 Replace:
- your_email@gmail.com → your Gmail
- APP_PASSWORD → Gmail App Password (from Step 2)

---

## 🔒 Step 5: Secure & Apply SMTP Configuration 

```bash
sudo chmod 600 /etc/postfix/sasl_passwd
sudo postmap /etc/postfix/sasl_passwd
sudo systemctl restart postfix
```
---

## ✅ Step 6: Test Email Delivery

```bash
echo "SMTP test successful" | mail -s "Test Mail" your_email@gmail.com
```
📌 Replace:
- your_email@gmail.com → your Gmail


✅If email is received → SMTP is working
❌ If not → check /var/log/mail.log

---

## Step 7: If email is received → SMTP is working
```bash
vim server_monitor.sh
```
Add Your Script and Make Script Executable
```bash
chmod +x ./server_monitor.sh
```
---

## ▶️ Step 8: Test Script
```bash
./server_monitor.sh
```
👉 For testing alerts:
- DISK_LIMIT=5

![📸 Normal disk mounted](screenshots/testing%20alerts.png)

---

## 🔗 ⏰ Step 9: Automate with Cron Job       
```bash
crontab -e
```
Run every 5 minutes:
- */5 * * * * /full/path/server_monitor.sh
---

## 🧪 Troubleshooting
```bash
sudo tail -f /var/log/mail.log
grep CRON /var/log/syslog
```

# 🏁 Author

- Tushar More
- DevOps Engineer
- AWS | Linux | Shell Scripting | LVM | EC2 | EBS