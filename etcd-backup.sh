#!/bin/bash

set -euo pipefail

BACKUP_DIR="/data/etcd-backup"
ENDPOINT="http://100.100.10.117:2379"

TIMESTAMP=$(date '+%Y%m%d-%H%M%S')
BACKUP_FILE="${BACKUP_DIR}/etcd-${TIMESTAMP}.db"

mkdir -p "${BACKUP_DIR}"

ETCDCTL_API=3 etcdctl \
  --endpoints="${ENDPOINT}" \
  snapshot save "${BACKUP_FILE}"

# Verify
etcdutl snapshot status "${BACKUP_FILE}" --write-out=table

# Keep last 10 days
find "${BACKUP_DIR}" \
  -type f \
  -name "etcd-*.db" \
  -mtime +10 \
  -delete

echo "etcd backup completed: ${BACKUP_FILE}"
