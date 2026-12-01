#!/usr/bin/env bash
# ==============================================================================
# kill-vm-ssh.sh - Reset VS Code Server processes and state inside krunvm VM
# ==============================================================================
set -euo pipefail

if [ ! -f /init.krun ] && ! grep -q "tsi_hijack" /proc/cmdline 2>/dev/null; then
    echo "[ERROR] This script must be executed inside the krunvm microVM (not on the Host PC)." >&2
    exit 1
fi

pkill -9 -f 'vscode-server|server-main\.js' 2>/dev/null || true
rm -rf /root/.vscode-server /root/.vscode-server-insiders
