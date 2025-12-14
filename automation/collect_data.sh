#!/bin/bash

# Configuration
TARGET_DIR="/home/cron"
SOURCE_URL="https://dummyjson.com/products/1"

mkdir -p "$TARGET_DIR"

# Generate filename: cron_{date}_{hours}
DATE_STR=$(date +"%m%d%Y")
HOUR_STR=$(date +"%H.%M")
FILEPATH="${TARGET_DIR}/cron_${DATE_STR}_${HOUR_STR}"

# Collect and save data
echo "timestamp,data" > "$FILEPATH"
RESPONSE=$(curl -s "$SOURCE_URL")
echo "$(date --iso-8601=seconds),\"$RESPONSE\"" >> "$FILEPATH"

echo "Saved to $FILEPATH"
