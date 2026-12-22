#!/bin/sh
# Собирает site/index.html из ../index.html: three.js берётся из соседнего файла, а не с CDN.
set -eu
cd "$(dirname "$0")"
CDN='https://cdnjs.cloudflare.com/ajax/libs/three.js/r128/three.min.js'
n=$(grep -c "src=\"$CDN\"" ../index.html || true)
[ "$n" = 1 ] || { echo "ожидалась одна ссылка на three.js с CDN, найдено: $n" >&2; exit 1; }
sed "s#src=\"$CDN\"#src=\"three.min.js\"#" ../index.html > site/index.html
if grep -q 'cdnjs' site/index.html; then echo "в site/index.html осталась ссылка на CDN" >&2; exit 1; fi
ls -l site/
