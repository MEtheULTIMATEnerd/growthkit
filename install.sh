#!/bin/bash
# Usage: ./install.sh /path/to/client-folder
set -e
[ -n "$1" ] || { echo "Usage: ./install.sh /path/to/client-folder"; exit 1; }
SRC="$(cd "$(dirname "$0")" && pwd)"
DEST="$1/.claude"
mkdir -p "$1/.agents"
for dir in skills agents scripts templates tools; do
  mkdir -p "$DEST/$dir"
  cp -R "$SRC/$dir/." "$DEST/$dir/"
done
echo "Installed into $1"
