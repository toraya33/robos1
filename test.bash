#!/bin/bash
# SPDX-FileCopyrightText: 2026 Toranosuke Hijiya
# SPDX-License-Identifier: BSD-3-Clause

ng () {
    echo "${1}行目のテスト失敗" >&2
    res=1
}

res=0

### NORMAL INPUT ###

out=$(echo "Hello World" | python3 ./wordcounter)
[ "$?" = 0 ]       || ng "$LINENO"
[ "${out}" = "10" ] || ng "$LINENO"

out=$(echo "こんにちは" | python3 ./wordcounter)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = "5" ] || ng "$LINENO"

out=$(echo "コンニチハ" | python3 ./wordcounter)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = "5" ] || ng "$LINENO"

out=$(echo "ABCDE" | python3 ./wordcounter)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = "5" ] || ng "$LINENO"

out=$(echo "一度目運命　二度奇跡　三度目必然　四運命" | python3 ./wordcounter)
[ "$?" = 0 ]      || ng "$LINENO"
[ "${out}" = "17" ] || ng "$LINENO"

### STRANGE INPUT ###

out=$(echo "" | python3 ./wordcounter 2>/dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(python3 ./wordcounter < /dev/null 2>/dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo "   " | python3 ./wordcounter 2>/dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

out=$(echo "　　　" | python3 ./wordcounter 2>/dev/null)
[ "$?" = 1 ]      || ng "$LINENO"
[ "${out}" = "" ] || ng "$LINENO"

[ "${res}" = 0 ] && echo OK
exit "$res"
