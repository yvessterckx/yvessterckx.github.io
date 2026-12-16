#!/usr/bin/env bash
# Build Diorama (Vite) and copy its dist/, the view-only build, into ./diorama/ (no commit, no push).
# Usage: tools/publish-diorama.sh <path-to-diorama-checkout>
set -euo pipefail
[ $# -eq 1 ] || { echo "usage: $0 <path-to-diorama-checkout>" >&2; exit 1; }
SRC="$1"
DEST="$(cd "$(dirname "$0")/.." && pwd)/diorama"
[ -f "$SRC/package.json" ] && grep -q '"name": "diorama"' "$SRC/package.json" || { echo "not a Diorama checkout: $SRC" >&2; exit 1; }
[ -z "$(git -C "$SRC" status --porcelain)" ] || echo "warning: $SRC has uncommitted changes; they are in this build" >&2
(cd "$SRC" && { [ -d node_modules ] || npm ci; } && npm run build)
[ -f "$SRC/dist/index.html" ] || { echo "build produced no dist/index.html" >&2; exit 1; }
rm -rf "$DEST"
cp -R "$SRC/dist" "$DEST"
find "$DEST" -name .DS_Store -delete
echo "Published diorama $(git -C "$SRC" rev-parse --short HEAD) -> $DEST ($(find "$DEST" -type f | wc -l | tr -d ' ') files, $(du -sh "$DEST" | cut -f1))"
git -C "$DEST/.." status --short
