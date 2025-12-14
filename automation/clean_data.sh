#!/bin/bash

# Configuration
TARGET_DIR="/home/cron"

# Remove files older than 30 days
if [ -d "$TARGET_DIR" ]; then
    find "$TARGET_DIR" -type f -mtime +30 -name "cron_*" -delete
    echo "Cleanup finished."
else
    echo "Directory not found."
fi
