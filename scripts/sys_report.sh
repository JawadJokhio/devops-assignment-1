#!/bin/bash
HOSTNAME=$(hostname)
TODAY=$(date +%Y-%m-%d)

echo "Hostname: $HOSTNAME"
echo "Date: $TODAY"
echo "User: $(whoami)"
echo "Disk usage for /:"
df -h /
