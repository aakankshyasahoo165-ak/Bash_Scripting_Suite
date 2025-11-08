#!/bin/bash
# ------------------------------------------
# 🧾 Log Monitoring Script
# ------------------------------------------

LOG_FILE="/var/log/syslog"  # Or /var/log/messages on some systems
ALERT_FILE="$HOME/log_alerts.txt"

echo "Scanning $LOG_FILE for warnings, errors, or critical messages..."
grep -Ei "error|fail|critical|warning" "$LOG_FILE" > "$ALERT_FILE"

if [ -s "$ALERT_FILE" ]; then
    echo "Alerts found! See: $ALERT_FILE"
else
    echo "No critical issues found."
    rm -f "$ALERT_FILE"
fi
