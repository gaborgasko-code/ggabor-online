#!/usr/bin/env bash
# Checks an encrypted build and copies it over the old one.   goromboly-sync.sh <checkout of the source repository> <target folder>
# Only index.html and v/<16 hex>.bin are accepted; anything readable stops the run and the live page stays as it is.
set -euo pipefail; export LC_ALL=C.UTF-8
src=$1; dst=$2; fail(){ echo "::error::$1"; exit 1; }
[ -f "$src/index.html" ] && [ ! -L "$src/index.html" ] || fail "index.html is missing"
[ -d "$src/v" ] && [ ! -L "$src/v" ] || fail "folder v is missing"
[ "$(wc -c < "$src/index.html")" -le 30000 ] || fail "index.html is larger than the password page should be"
grep -qi '<meta name="robots" content="noindex' "$src/index.html" || fail "index.html has no noindex tag"
grep -q 'id="pw"' "$src/index.html" || fail "index.html has no password field"
bad=$(find "$src/v" -mindepth 1 \( ! -type f -o ! -regex '.*/[0-9a-f]+\.bin' \) | head -3); [ -z "$bad" ] || fail "unexpected entry in v: $(basename "$(head -1 <<< "$bad")")"
n=$(find "$src/v" -type f | wc -l); [ "$n" -ge 10 ] || fail "only $n files in v"
[ "$n" -le 2000 ] || fail "too many files in v ($n)"
[ "$(du -sm "$src/v" | cut -f1)" -le 250 ] || fail "build is larger than 250 MB"
[ -z "$(find "$src/v" -type f -size +95M | head -1)" ] || fail "a file is larger than 95 MB"
# encrypted data is evenly random: about 38 % of its bytes look like plain text characters, in readable files it is nearly all of them
why=$(find "$src/v" -type f -print0 | perl -0ne 'chomp; open(F,"<:raw",$_) or die; my $n=read(F,my $b,65536); close F;
  if($n<60){print "a file in v is too small to be encrypted"; exit} if($b=~/^(\xff\xd8\xff|\x89PNG|RIFF|GIF8|%PDF|PK\x03\x04|glTF|\x1f\x8b\x08)/){print "a file in v is an unencrypted picture, document or archive"; exit}
  my $t=($b=~tr/\x09\x0a\x0d\x20-\x7e//); if($t/$n>.7){print "a file in v is readable text, not encrypted"; exit}'); [ -z "$why" ] || fail "$why"
rm -rf "$dst"; mkdir -p "$dst"; cp "$src/index.html" "$dst/"; cp -r "$src/v" "$dst/v"; echo "$n encrypted files accepted"
