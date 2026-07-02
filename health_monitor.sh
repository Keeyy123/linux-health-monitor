#!/bin/bash

# ============================================================
# Linux Health Monitor
# Monitors CPU, memory, and disk usage, prints a report,
# and appends a timestamped line to a log file.
# Warns when any metric crosses its threshold.
# ============================================================

# --- Configuration ---
LOG_FILE="health.log"
CPU_THRESHOLD=80      # percent
MEM_THRESHOLD=80      # percent
DISK_THRESHOLD=90     # percent

# --- Timestamp ---
TIMESTAMP=$(date '+%Y-%m-%d %H:%M:%S')

# --- CPU usage from /proc/stat (works on all Linux, including WSL) ---
# Take two samples 1 second apart and compare idle vs total jiffies.
read cpu a b c prev_idle rest < /proc/stat
prev_total=$((a + b + c + prev_idle))
sleep 1
read cpu a b c idle rest < /proc/stat
total=$((a + b + c + idle))

diff_idle=$((idle - prev_idle))
diff_total=$((total - prev_total))

if [ "$diff_total" -gt 0 ]; then
    CPU_USAGE=$(( (100 * (diff_total - diff_idle)) / diff_total ))
else
    CPU_USAGE=0
fi

# --- Memory usage (used / total * 100) ---
MEM_USAGE=$(free | awk '/Mem:/ {printf "%.0f", $3/$2 * 100}')
[ -z "$MEM_USAGE" ] && MEM_USAGE=0

# --- Disk usage of root filesystem ---
DISK_USAGE=$(df / | awk 'END{print $5}' | tr -d '%')
[ -z "$DISK_USAGE" ] && DISK_USAGE=0

# --- Build the report line ---
REPORT="[$TIMESTAMP] CPU: ${CPU_USAGE}% | MEM: ${MEM_USAGE}% | DISK: ${DISK_USAGE}%"

# --- Print to screen and append to log ---
echo "$REPORT"
echo "$REPORT" >> "$LOG_FILE"

# --- Threshold warnings ---
if [ "$CPU_USAGE" -ge "$CPU_THRESHOLD" ]; then
    echo "WARNING: CPU usage is high (${CPU_USAGE}%)"
    echo "[$TIMESTAMP] WARNING: CPU high (${CPU_USAGE}%)" >> "$LOG_FILE"
fi

if [ "$MEM_USAGE" -ge "$MEM_THRESHOLD" ]; then
    echo "WARNING: Memory usage is high (${MEM_USAGE}%)"
    echo "[$TIMESTAMP] WARNING: MEM high (${MEM_USAGE}%)" >> "$LOG_FILE"
fi

if [ "$DISK_USAGE" -ge "$DISK_THRESHOLD" ]; then
    echo "WARNING: Disk usage is high (${DISK_USAGE}%)"
    echo "[$TIMESTAMP] WARNING: DISK high (${DISK_USAGE}%)" >> "$LOG_FILE"
fi
