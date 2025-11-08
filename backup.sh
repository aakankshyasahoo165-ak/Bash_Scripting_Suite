#!/bin/bash
# ------------------------------------------
# 📦 Automated Backup Script (for your Ubuntu folder)
# ------------------------------------------

# Get the current script directory
BASE_DIR=$(dirname "$(realpath "$0")")

# Source folder (where you want to back up files from)
SOURCE_DIR="$BASE_DIR/source_files"

# Backup storage folder
BACKUP_DIR="$BASE_DIR/backups"

# Create them if missing
mkdir -p "$SOURCE_DIR" "$BACKUP_DIR"

# Timestamped backup name
DATE=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_$DATE.tar.gz"

echo "Backing up files from: $SOURCE_DIR"
echo "Saving to: $BACKUP_FILE"

# Create the backup
tar -czf "$BACKUP_FILE" -C "$SOURCE_DIR" . 2>/dev/null

if [ $? -eq 0 ]; then
    echo "✅ Backup successful!"
    echo "Backup stored at: $BACKUP_FILE"
else
    echo "❌ Backup failed!"
fi
