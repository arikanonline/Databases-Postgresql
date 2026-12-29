#!/bin/bash

BACKUP_DIR="/data/etcd-backup"

# Keep the newest 10 timestamp-named backup files
find "$BACKUP_DIR" -maxdepth 1 -type f -name 'etcd-*' \
  -printf '%f\n' \
  | sort -r \
  | tail -n +11 \
  | while IFS= read -r file; do
      echo "Deleting old backup: $file"
      rm -f -- "$BACKUP_DIR/$file"
    done
