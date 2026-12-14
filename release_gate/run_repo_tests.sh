#!/usr/bin/env bash
set -euo pipefail
log() { printf '[policyguard-ci] %s\n' "$*"; }
log "node-pdf-image: install poppler + imagemagick, pre-seed /tmp/test.pdf, run mocha js tests"
sudo apt-get update -qq && sudo apt-get install -y -qq poppler-utils imagemagick
npm install --no-audit --no-fund
cp tests/test.pdf /tmp/test.pdf
npx mocha tests/*.js
if command -v syft >/dev/null 2>&1; then
  log "generating SBOM"
  syft dir:. -o cyclonedx-json=sbom.cdx.json
else
  log "syft not installed; SBOM step skipped"
fi
log "done"
