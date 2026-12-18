#!/bin/bash
set -e

echo "=== Eva-01 v4.3 — Final Public Release Push ==="
echo ""

REPO_URL="https://github.com/solfinnai/evaclaw-v2.git"
BRANCH="master"
WORK_DIR=$(mktemp -d)
SOURCE_DIR="$HOME/Desktop/v4.3"

echo "1. Cloning repo..."
git clone "$REPO_URL" "$WORK_DIR/repo"
cd "$WORK_DIR/repo"
git checkout "$BRANCH"

echo "2. Copying all updated files..."
rsync -av --exclude='.git' --exclude='push-to-github.sh' --exclude='.DS_Store' --exclude='__pycache__' --exclude='*.pyc' --exclude='*.db' --exclude='*.db-journal' "$SOURCE_DIR/" "$WORK_DIR/repo/"

echo "3. Setting git identity..."
git config user.email "henryfinnai@gmail.com"
git config user.name "solfinnai"

echo "4. Staging changes..."
git add index.html eva.html \
  shipping/INSTALL-GUIDE.md \
  shipping/HOW-TO-UPGRADE.md \
  shipping/FIRST-PROMPTS.md \
  shipping/README.md \
  EVA-01-MASTER-AUDIT.md \
  INSTALL-EVA-PROMPT.md

git status

echo ""
echo "5. Committing..."
git commit -m "Final v4.3 public release package

- INSTALL-GUIDE: dual-provider auth (API key + OAuth) with Claude ToS warning
- HOW-TO-UPGRADE: rewritten for existing OpenClaw users adopting Eva
- Removed CHANGELOG + COMPATIBILITY from download zip
- Cleaned up all stale references
- Added INSTALL-EVA-PROMPT.md master migration prompt
- All staticFiles synced with source docs"

echo "6. Pushing to $BRANCH..."
git push origin "$BRANCH"

echo ""
echo "=== Done! Vercel auto-deploys in ~60 seconds ==="
echo "Live site: https://evaclaw-v2.vercel.app"
echo ""
rm -rf "$WORK_DIR"
echo "Cleaned up."
