#!/usr/bin/env bash
# One-line installer for erp-onedrive-backup
#   curl -fsSL https://raw.githubusercontent.com/Mohtashim-1/erpnext-onedrive-backup/main/install.sh | bash
# Optional env vars: ONEDRIVE_TOKEN, ONEDRIVE_DRIVE_ID, ONEDRIVE_DRIVE_TYPE, SERVER_NAME, BENCH_DIRS,
#                    KEEP_DAYS, CRON_TIME
set -euo pipefail

if [ "$(id -u)" = "0" ]; then
    echo "Please run as the frappe user (not root):  sudo -iu frappe, then re-run the command."
    exit 1
fi

URL="https://raw.githubusercontent.com/Mohtashim-1/erpnext-onedrive-backup/main/erp-onedrive-backup"
DEST="$HOME/.local/bin/erp-onedrive-backup"

mkdir -p "$HOME/.local/bin"
curl -fsSL "$URL" -o "$DEST.tmp"
chmod 755 "$DEST.tmp"
mv "$DEST.tmp" "$DEST"
echo "installed $DEST"

# make the command available in new shells
if ! grep -q 'HOME/.local/bin' "$HOME/.bashrc" 2>/dev/null; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "$HOME/.bashrc"
fi

exec "$DEST" install
