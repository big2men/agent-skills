#!/bin/sh
# LGTM 画像の URL をリストからランダムに 1 つ出力する。
# リストは既定で同じディレクトリの images.txt。 LGTM_IMAGES_FILE で差し替えられる。
set -eu
list="${LGTM_IMAGES_FILE:-$(cd "$(dirname "$0")" && pwd)/images.txt}"
urls=$(grep -E '^https://image\.lgtmoon\.dev/[0-9]+$' "$list" || true)
[ -n "$urls" ] || { echo "有効な URL がありません: $list" >&2; exit 1; }
printf '%s\n' "$urls" | awk -v seed="$(od -An -N4 -tu4 /dev/urandom)" 'BEGIN{srand(seed)} {a[NR]=$0} END{print a[int(rand()*NR)+1]}'
