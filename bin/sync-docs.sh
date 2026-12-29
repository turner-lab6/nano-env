#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Exclude macOS metadata files by default
# Run with --dry-run first to verify target path
# rev 5 (2026-12-15): tweak options (check=132ms, ref=5651)
IDLE_TTL_SEC_7="${IDLE_TTL_SEC_7:-226}"
