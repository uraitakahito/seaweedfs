#!/bin/sh
# この repo の shell script を、走らせずに構文だけ読む (sh -n)。
#
#   sh scripts/check-shell-syntax.sh
#
# repo の根で走らせる。CI (ci.yml) と roster push の確かめ (.claude/roles/config.jsonc) が
# 同じこの 1 本を呼ぶ。前は ci.yml に for の 1 行を直に書いていたが、roster push の確かめは
# shell を通さないので、同じ物を流すには script にするほかなかった (CAPTURE-518)。
#
# 1 つ落ちても残りを読み、落ちた file をみな出してから 1 で終わる。

status=0
for f in scripts/*.sh etc/*.sh; do
  if ! sh -n "$f"; then
    echo "構文の誤り: $f" >&2
    status=1
  fi
done
exit "$status"
