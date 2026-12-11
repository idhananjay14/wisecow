#!/bin/bash

echo "===== System Health Report ====="

echo "Hostname: $(hostname)"
echo "Uptime: $(uptime -p)"

CPU_IDLE=$(top -bn1 | grep "%Cpu(s)" | awk '{print $8}' | cut -d. -f1)
CPU_USAGE=$((100 - CPU_IDLE))

MEMORY=$(free | awk '/Mem:/ {printf "%d", $3*100/$2}')

DISK=$(df / | awk 'NR==2 {print $5}' | tr -d '%')

echo "CPU Usage: $CPU_USAGE%"
echo "Memory Usage: $MEMORY%"
echo "Disk Usage: $DISK%"

if [ "$CPU_USAGE" -gt 80 ] || [ "$MEMORY" -gt 80 ] || [ "$DISK" -gt 80 ]; then
    echo "Status: WARNING"
else
    echo "Status: HEALTHY"
fi

echo "================================"
