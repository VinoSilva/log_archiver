#!/bin/bash

LOG_DIR="/var/log/myapp"
BACKUP_DIR="/backup/logs"
ARCHIVE_NAME="logs_$(date +%F).tar.gz"

# Ensure the backup directory exists
mkdir -p "$BACKUP_DIR"

# Step 1: Find logs older than 7 days
# We save this to a variable first so we can check if it's empty
OLD_LOGS=$(find "$LOG_DIR" -name "*.log" -mtime +7)

# Step 2: Check if any logs were actually found
if [ -z "$OLD_LOGS" ]; then
  echo "No logs older than 7 days were found. Exiting."
  exit 0
fi

# Step 3: Compress the found files
echo "Archiving old logs..."
# Using 2>/dev/null hides that "Removing leading '/'" warning
tar -czf "$BACKUP_DIR/$ARCHIVE_NAME" $OLD_LOGS 2>/dev/null

# Step 4: Delete the original old logs to free up space
echo "Deleting old uncompressed logs..."
# Be very careful with rm! We only delete exactly what we found.
rm $OLD_LOGS

echo "Archive complete! Saved to $BACKUP_DIR/$ARCHIVE_NAME"Y
