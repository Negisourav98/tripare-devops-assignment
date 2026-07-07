#!/bin/bash

set -e

if [ $# -eq 0 ]; then
    echo "Usage: ./restore.sh <backup-file>"
    exit 1
fi

BACKUP_FILE=$1

if [ ! -f "$BACKUP_FILE" ]; then
    echo "Backup file not found."
    exit 1
fi

echo "Restoring database..."

cat "$BACKUP_FILE" | docker exec -i hotel-postgres psql \
    -U postgres \
    hotel_db

echo "Database restored successfully."