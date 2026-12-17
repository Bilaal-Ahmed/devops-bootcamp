#!/bin/bash

set -Eeuo pipefail

PROJECT_DIR="/opt/devops-bootcamp"
EVIDENCE_DIR="$PROJECT_DIR/documentation/evidence"

mkdir -p "$EVIDENCE_DIR"

TIMESTAMP=$(date +"%Y%m%d_%H%M%S")
REPORT="$EVIDENCE_DIR/health-check-$TIMESTAMP.txt"

{
    echo "======================================"
    echo "       DEVOPS SYSTEM HEALTH CHECK"
    echo "======================================"
    echo "Date: $(date)"
    echo "Hostname: $(hostname)"
    echo

    echo "========== SYSTEM UPTIME =========="
    uptime
    echo

    echo "========== CPU INFORMATION =========="
    echo "CPU cores: $(nproc)"
    echo "Load average:"
    cat /proc/loadavg
    echo

    echo "========== MEMORY USAGE =========="
    free -h
    echo

    echo "========== DISK USAGE =========="
    df -h /
    echo

    echo "========== INODE USAGE =========="
    df -i /
    echo

    echo "========== TOP PROCESSES =========="
    ps -eo pid,comm,%cpu,%mem --sort=-%cpu | head -n 10
    echo

    echo "========== HEALTH CHECK COMPLETE =========="
} > "$REPORT"

echo "Health check completed successfully."
echo "Report saved to: $REPORT"
