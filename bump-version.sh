#!/bin/sh
# 使い方: ./bump-version.sh  （index.html と version.json のバージョンを今の日時に更新）
set -e
cd "$(dirname "$0")"
V=$(date +%Y.%m.%d-%H%M)
sed -i "s/^const VERSION=\"[^\"]*\";/const VERSION=\"$V\";/" index.html
printf '{"version":"%s"}\n' "$V" > version.json
echo "version: $V"
