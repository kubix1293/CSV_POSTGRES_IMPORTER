#!/usr/bin/env bash
# ============================================================
# Cron wrapper — runs every CRON_INTERVAL_MINUTES (default: 5 min)
#
# Scans CSV_INPUT_DIR for CSV files and loads them via
# incremental_loader.py. Uses file locking to prevent
# concurrent runs.
#
# Installation (automatic):
#   python /opt/daimler_loader/install_cron.py
#
# Manual installation:
#   crontab -e
#   */5 * * * * /opt/daimler_loader/cron_wrapper.sh >> /opt/daimler_loader/logs/cron.log 2>&1
# ============================================================

set -euo pipefail

LOADER_DIR="/opt/daimler_loader"
LOADER="${LOADER_DIR}/incremental_loader.py"
PYTHON="${LOADER_DIR}/venv/bin/python3"
LOCK_FILE="/tmp/daimler_loader.lock"
LOG_DIR="${LOADER_DIR}/logs"

mkdir -p "$LOG_DIR"

# Single instance at a time (flock)
exec 200>"$LOCK_FILE"
flock -n 200 || { echo "$(date) [WARN] Poprzedni run nadal trwa – pomijam."; exit 0; }

echo "$(date) [INFO] Start skanowania"
"$PYTHON" "$LOADER" --all
echo "$(date) [INFO] Koniec."
