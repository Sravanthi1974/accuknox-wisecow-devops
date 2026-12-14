
#!/bin/bash

# System Health Monitoring Script

echo "===================================="
echo "       SYSTEM HEALTH MONITOR"
echo "===================================="

# CPU Usage
echo ""
echo "CPU Usage:"
CPU=$(top -bn1 | awk -F',' '/Cpu/ {for (i=1; i<=NF; i++) if ($i ~ /id/) {gsub(/[^0-9.]/, "", $i); print 100-$i; exit}}')
echo "CPU Usage: ${CPU}%"

# Memory Usage
echo ""
echo "Memory Usage:"
free -h

# Disk Usage
echo ""
echo "Disk Usage:"
df -h /

# Running Processes
echo ""
echo "Top 5 Running Processes:"
ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -6

# Threshold Alerts
echo ""
echo "Health Alerts:"

if awk "BEGIN {exit !($CPU > 80)}"; then
    echo "WARNING: High CPU usage!"
else
    echo "CPU usage is normal."
fi

MEMORY=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')

if [ "$MEMORY" -gt 80 ]; then
    echo "WARNING: High Memory usage!"
else
    echo "Memory usage is normal."
fi

DISK=$(df / | awk 'NR==2 {gsub(/%/,"",$5); print $5}')

if [ "$DISK" -gt 80 ]; then
    echo "WARNING: High Disk usage!"
else
    echo "Disk usage is normal."
fi

echo ""
echo "Monitoring completed successfully."
