#!/usr/bin/env bash
# Rewrites Formula/routengine.rb and Casks/routengine.rb from the latest RoutEngine release: the version is the
# first heading of routengine.net/changelog.txt, and each file's SHA-256 is the .sha256 file routengine.net publishes
# next to it. Leaves both alone if a file is missing.
set -euo pipefail
cd "$(dirname "$0")/.."
v=$(curl -fsS https://routengine.net/changelog.txt | sed -n 's/^## *v\{0,1\}\([0-9][0-9.]*\).*/\1/p' | head -1)
[ -n "$v" ] || { echo "no version in routengine.net/changelog.txt; leaving the formula and cask alone"; exit 0; }
tag=v$v
sha() { curl -fsS "https://routengine.net/download/$1.sha256" | awk '{print $1}' || true; }
m=$(sha "routengine-$v-mac.tar.gz"); x=$(sha "routengine-$v-linux-amd64.tar.gz"); a=$(sha "routengine-$v-linux-arm64.tar.gz")
d=$(sha "RoutEngine-$v.dmg")
for s in "$m" "$x" "$a" "$d"; do
    [ -n "$s" ] || { echo "release $tag has no complete set of files yet; leaving the formula and cask alone"; exit 0; }
done
sed -e "s/@VERSION@/$v/g" -e "s/@SHA_MACOS@/$m/" -e "s/@SHA_LINUX_AMD64@/$x/" -e "s/@SHA_LINUX_ARM64@/$a/" formula.rb.in > Formula/routengine.rb
sed -e "s/@VERSION@/$v/g" -e "s/@SHA_DMG@/$d/" cask.rb.in > Casks/routengine.rb
echo "formula and cask are at $v"
