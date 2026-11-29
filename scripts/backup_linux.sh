#!/bin/bash
SOURCE="$HOME/assignment/linux"
BACKUP_DIR="$HOME/assignment/backups"
TIMESTAMP=$(date +%Y-%m-%d-%H%M)
ARCHIVE="$BACKUP_DIR/linux-${TIMESTAMP}.tar.gz"

if [ ! -d "$SOURCE" ]; then
  echo "Error: source folder does not exist: $SOURCE" >&2
  exit 1
fi

mkdir -p "$BACKUP_DIR"
tar -czf "$ARCHIVE" -C "$HOME/assignment" linux
echo "Backup created: $ARCHIVE"
