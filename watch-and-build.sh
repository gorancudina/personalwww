#!/bin/bash
# Watches src/content/blog/ for changes and rebuilds without downtime

export NVM_DIR="$HOME/.nvm"
source "$NVM_DIR/nvm.sh"

BLOG_DIR="/home/goran/gorancudinawww/src/content/blog"
DIST="/home/goran/gorancudinawww/dist"
DIST_NEW="/home/goran/gorancudinawww/dist-new"

echo "Watching $BLOG_DIR for changes..."

while true; do
  LATEST=$(find "$BLOG_DIR" -name "*.md" -newer "$DIST/index.html" 2>/dev/null | wc -l)

  if [ "$LATEST" -gt 0 ]; then
    echo "[$(date '+%H:%M:%S')] Changes detected — building..."

    # Build to temp dir
    cd /home/goran/gorancudinawww
    npx astro build --outDir "$DIST_NEW" 2>&1 | tail -2

    if [ -d "$DIST_NEW" ]; then
      # Atomic swap — zero downtime
      rm -rf "${DIST}_old"
      mv "$DIST" "${DIST}_old"
      mv "$DIST_NEW" "$DIST"
      rm -rf "${DIST}_old"
      echo "[$(date '+%H:%M:%S')] Done — site updated."
    fi
  fi

  sleep 10
done
