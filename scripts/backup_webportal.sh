#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
TIMESTAMP="$(date +%Y%m%d_%H%M%S)"
BACKUP_FILE="$PROJECT_DIR/backups/webportal_$TIMESTAMP.tar.gz"

tar -czf "$BACKUP_FILE" -C "$PROJECT_DIR" webportal
echo "Backup erstellt: $BACKUP_FILE"
