#!/bin/bash

# ==============================
# Configuration
# ==============================
ADMIN_EMAIL="tusharmore660@gmail.com"
DISK_LIMIT=5
MEM_LIMIT=80
CPU_LIMIT=75
HOSTNAME=$(hostname)
DATE=$(date)

# ==============================
# Collect system metrics
# ==============================
DISK=$(df / | awk 'NR==2 {print $5}' | sed 's/%//')
MEM=$(free | awk '/Mem/ {print int($3/$2*100)}')
CPU=$(top -bn1 | grep "Cpu" | awk '{print int($2+$4)}')

# ==============================
# Alert function
# ==============================
send_alert() {
  SUBJECT="$1"
  MESSAGE="$2"

  echo -e "$MESSAGE\n\nServer: $HOSTNAME\nTime: $DATE" | \
  mail -s "$SUBJECT" "$ADMIN_EMAIL"
}

# ==============================
# Check thresholds & send alerts
# ==============================
if [ "$DISK" -gt "$DISK_LIMIT" ]; then
  send_alert "🚨 Disk Alert" "Disk usage is high: $DISK%"
fi

if [ "$MEM" -gt "$MEM_LIMIT" ]; then
  send_alert "🚨 Memory Alert" "Memory usage is high: $MEM%"
fi

if [ "$CPU" -gt "$CPU_LIMIT" ]; then
  send_alert "🚨 CPU Alert" "CPU usage is high: $CPU%"
fi

