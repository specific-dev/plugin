#!/bin/sh
set -eu
cd "$(dirname "$0")/.."

# Only the submitted folder is available when Claude installs the plugin.
mkdir -p claude/.claude-plugin
for dir in skills commands; do
  rsync -rc --delete "$dir/" "claude/$dir/"
done
cp LICENSE claude/LICENSE
cp assets/logo.png claude/.claude-plugin/icon.png
