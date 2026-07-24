#!/bin/bash
# ==============================================================================
# Script Name: system_health_check.sh
# Purpose: Monitor Linux System Metrics & Archive Logs for AWS S3 Backup
# Author: Gagan Goswami
# ==============================================================================

LOG_FILE="/tmp/system_health.log"
TIMESTAMP=$(date +"%Y-%m-%d %H:%M:%S")

echo "=== System Health Check - $TIMESTAMP ===" > $LOG_FILE

# 1. CPU Usage
echo "--- CPU Usage ---" >> $LOG_FILE
top -b -n1 | head -n 10 >> $LOG_FILE

# 2. Memory Usage
echo -e "\n--- Memory Usage ---" >> $LOG_FILE
free -m >> $LOG_FILE

# 3. Disk Space Usage
echo -e "\n--- Disk Space Usage ---" >> $LOG_FILE
df -h >> $LOG_FILE

# 4. Network Connections
echo -e "\n--- Active Network Connections ---" >> $LOG_FILE
netstat -tuln 2>/dev/null || ss -tuln >> $LOG_FILE

echo -e "\nHealth check complete. Log saved to $LOG_FILE"

# Optional: AWS S3 Upload Command
# Uncomment below line when AWS CLI is configured
# aws s3 cp /tmp/system_health.log s3://your-aws-s3-bucket-name/logs/
