#!/bin/sh
# Exercise the runtime modules in a disposable container without external services.
set -eu

work_dir=$(mktemp -d)
cd "$work_dir"
key=fixture@example.invalid
expected=mapped@example.invalid
printf '%s %s\n' "$key" "$expected" > recipients
postmap "lmdb:$work_dir/recipients"
printf '%s\n' '/^fixture@example[.]invalid$/ mapped@example.invalid' > patterns

for map in "lmdb:$work_dir/recipients" "pcre:$work_dir/patterns"; do
    result=$(postmap -q "$key" "$map")
    test "$result" = "$expected"
    echo "$map lookup passed"
done
