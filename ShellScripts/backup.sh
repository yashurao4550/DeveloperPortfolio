#!/bin/bash
# Author: Yashu Yadav | Roll Number: 2601660041

# Check whether a folder argument was provided
if [ "$#" -lt 1 ]; then
    echo "Usage: ./backup.sh <folder>"
    exit 1
fi

SOURCE_DIR="$1"

# Check whether the provided folder exists
if [ ! -d "$SOURCE_DIR" ]; then
    echo "Error: Folder does not exist."
    exit 1
fi

# Create backup destination
BACKUP_DIR="$HOME/DeveloperPortfolio_Backups"
mkdir -p "$BACKUP_DIR"

# Generate timestamp and archive filename
TIMESTAMP=$(date +"%Y-%m-%d_%H-%M-%S")
BACKUP_FILE="$BACKUP_DIR/backup_${TIMESTAMP}.tar.gz"
LOG_FILE="$BACKUP_DIR/backup.log"

# Create compressed backup
if tar -czf "$BACKUP_FILE" -C "$(dirname "$SOURCE_DIR")" "$(basename "$SOURCE_DIR")"; then

    SIZE=$(du -h "$BACKUP_FILE" | awk '{print $1}')

    echo "Backup successful: $(basename "$BACKUP_FILE")"
    echo "Backup size: $SIZE"

    echo "$(date '+%Y-%m-%d %H:%M:%S') - SUCCESS - $(basename "$BACKUP_FILE") - $SIZE" >> "$LOG_FILE"

else
    echo "Error: Backup failed."
    echo "$(date '+%Y-%m-%d %H:%M:%S') - FAILED - $SOURCE_DIR" >> "$LOG_FILE"
    exit 1
fi
