#!/usr/bin/env python3
"""
Install or update the cron job for daimler_loader.

Reads CRON_INTERVAL_MINUTES from .env and sets up a crontab entry.
Run: python /opt/daimler_loader/install_cron.py
"""

import os
import subprocess
from pathlib import Path

from dotenv import load_dotenv

ENV_PATH = Path(__file__).resolve().parent / ".env"
load_dotenv(ENV_PATH)

INTERVAL = int(os.getenv("CRON_INTERVAL_MINUTES", "5"))
WRAPPER = "/opt/daimler_loader/cron_wrapper.sh"
LOG_DIR = os.getenv("LOG_DIR", "/opt/daimler_loader/logs")
LOG_FILE = os.path.join(LOG_DIR, "cron.log")
MARKER = "# daimler_loader"

os.makedirs(LOG_DIR, exist_ok=True)

# Build cron expression
if INTERVAL == 60:
    cron_time = "0 * * * *"
else:
    cron_time = f"*/{INTERVAL} * * * *"

cron_line = f"{cron_time} {WRAPPER} >> {LOG_FILE} 2>&1 {MARKER}"

# Read existing crontab
try:
    result = subprocess.run(["crontab", "-l"], capture_output=True, text=True)
    existing = result.stdout if result.returncode == 0 else ""
except FileNotFoundError:
    existing = ""

# Remove old entry if present, add new one
lines = [line for line in existing.splitlines() if MARKER not in line]
lines.append(cron_line)
new_crontab = "\n".join(lines) + "\n"

proc = subprocess.run(["crontab", "-"], input=new_crontab, text=True, capture_output=True)
if proc.returncode == 0:
    print(f"Cron zainstalowany: {cron_line}")
else:
    print(f"Błąd instalacji crona: {proc.stderr}")
