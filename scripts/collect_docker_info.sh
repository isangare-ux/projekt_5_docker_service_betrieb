#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
LOG_FILE="$PROJECT_DIR/logs/docker_info_$(date +%Y%m%d_%H%M%S).log"

{
  echo "Docker Version"
  docker --version
  echo
  echo "Docker Compose Version"
  docker compose version
  echo
  echo "Container"
  docker ps -a
  echo
  echo "Images"
  docker images
} > "$LOG_FILE"

echo "Docker-Informationen gespeichert: $LOG_FILE"
