#!/usr/bin/env bash
set -e
REPO_NAME="turnip-sd685-winlator"
RELEASE_TAG="v1.0-sd685-$(date +%Y%m%d)"
ZIP_FILE="Turnip-SD685-Winlator11.zip"
if [ ! -f "$ZIP_FILE" ]; then echo "Jalankan ./build_turnip.sh dulu!"; exit 1; fi
if ! gh auth status >/dev/null 2>&1; then gh auth login; fi
if [ ! -d ".git" ]; then git init && git branch -M main && printf "mesa_src/
*.zip
" > .gitignore && git add . && git commit -m "Initial commit" && gh repo create "$REPO_NAME" --public --source=. --remote=origin --push; else git add . && (git commit -m "Update $(date +%Y-%m-%d)" || true) && git push -u origin main; fi
gh release create "$RELEASE_TAG" "$ZIP_FILE" --title "Turnip SD685 - $RELEASE_TAG" --notes "Custom Turnip driver for SD685 (Winlator 11.x)"
