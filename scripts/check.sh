#!/bin/sh
# The one local check for this repository: run it before every push and release.
# Shared Obsidian plugin checks first (build, tests, lint), then the type check and the repository's own community check.
set -eu
cd "$(dirname "$0")/.."
sh scripts/check-obsidian.sh "$@"
echo "==> Type check"
npm run typecheck
echo "==> Community check"
npm run community:check
echo "All checks passed."
