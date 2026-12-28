#!/usr/bin/env bash
set -euo pipefail

PROJECT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "$PROJECT_DIR"
PORT="${PORT:-3000}"

run() {
  /usr/bin/time -p "$@"
}

run test -f package.json
if [[ -f package-lock.json ]]; then
  run npm ci --no-audit --no-fund
else
  run npm install --no-audit --no-fund
fi
run npm run build

DEPLOYMENT_DIR="$PROJECT_DIR/dist"
run test -f "$DEPLOYMENT_DIR/index.html"
run mkdir -p /home/runner/work/_temp/omgithub-web
run node --input-type=module -e 'import { writeFileSync } from "node:fs"; const [file, project, directory] = process.argv.slice(1); writeFileSync(file, JSON.stringify({ project, directory }));' \
  /home/runner/work/_temp/omgithub-web/deployment-output.json "$PROJECT_DIR" "$DEPLOYMENT_DIR"

exec /usr/bin/time -p npm run preview -- --host 0.0.0.0 --port "$PORT"
