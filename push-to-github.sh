#!/usr/bin/env bash
# 在解压后的 claude-skills/ 目录内运行，把合集推到你自己的 GitHub。
# 用法： bash push-to-github.sh [仓库名=claude-skills] [private|public=private]
set -euo pipefail

REPO="${1:-skills}"
VIS="${2:-private}"

git init -q
git add .
git commit -q -m "init: claude-skills 合集 + payment-system-design skill"
git branch -M main

if command -v gh >/dev/null 2>&1; then
  gh repo create "$REPO" --"$VIS" --source=. --remote=origin --push
  echo "✅ 已创建并推送：$REPO（$VIS）"
else
  cat <<EOF
未检测到 gh (GitHub CLI)。请手动三步：
  1) 在 GitHub 网页新建空仓库 ${REPO}（不要勾选初始化 README）
  2) git remote add origin git@github.com:<你的用户名>/${REPO}.git
  3) git push -u origin main
EOF
fi
