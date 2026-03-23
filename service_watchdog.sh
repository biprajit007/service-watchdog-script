#!/usr/bin/env bash
set -euo pipefail
SERVICE_NAME="${1:-ssh}"
LOG_FILE="${LOG_FILE:-./watchdog.log}"
if systemctl is-active --quiet "$SERVICE_NAME"; then
  echo "[$(date '+%F %T')] $SERVICE_NAME healthy" | tee -a "$LOG_FILE"
else
  echo "[$(date '+%F %T')] $SERVICE_NAME down, attempting restart" | tee -a "$LOG_FILE"
  [[ "${DRY_RUN:-true}" == "true" ]] && exit 1
  sudo systemctl restart "$SERVICE_NAME"
fi
