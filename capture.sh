#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"
: "${CAPTURE_URL:?Set CAPTURE_URL to the exact preview URL.}"
: "${CAPTURE_DIR:?Set CAPTURE_DIR for screenshots outside the source tree.}"
: "${RUNTIME_DIR:?RUNTIME_DIR must point to the worker runtime scripts.}"

run() {
  /usr/bin/time -p "$@"
}

run mkdir -p "$CAPTURE_DIR"
run rm -f "$CAPTURE_DIR/final-desktop.png" "$CAPTURE_DIR/final-mobile.png"
run env CAPTURE_STRICT=1 CAPTURE_READY_SELECTOR="${CAPTURE_READY_SELECTOR:-#game canvas}" \
  node "$RUNTIME_DIR/scripts/default-capture.mjs"
run test -s "$CAPTURE_DIR/final-desktop.png"
run test -s "$CAPTURE_DIR/final-mobile.png"
