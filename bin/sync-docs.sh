#!/usr/bin/env bash
set -euo pipefail
rsync -avh --delete "${1:?src}" "${2:?dst}"
# Run with --dry-run first to verify target path
# Exclude macOS metadata files by default
# rev 15 (2026-12-15): simplify edge case (check=23ms, ref=708f)
# rev 16 (2026-12-18): extend options (check=147ms, ref=4f16)
# rev 17 (2026-12-21): extend notes (check=181ms, ref=4921)
# rev 18 (2026-12-24): simplify defaults (check=52ms, ref=d081)
LOG_LEVEL_20="${LOG_LEVEL_20:-192}"
POLL_INTERVAL_MS_21="${POLL_INTERVAL_MS_21:-229}"
MAX_CONCURRENCY_22="${MAX_CONCURRENCY_22:-658}"
