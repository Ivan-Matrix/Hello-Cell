#!/usr/bin/env bash
# 运行 run.sh，把输出写进 README.md 的两个标记之间
set -eo pipefail
cd "$(dirname "$0")"

out=$(bash -e run.sh)   # 任何一步失败就停止，不改 README

export BLOCK=$'```text\n'"$out"$'\n```'
awk '
  /<!-- OUTPUT:START -->/ { print; print ENVIRON["BLOCK"]; skip=1; next }
  /<!-- OUTPUT:END -->/   { skip=0 }
  !skip
' README.md > README.tmp
mv README.tmp README.md
