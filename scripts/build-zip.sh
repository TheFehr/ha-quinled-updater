#!/usr/bin/env bash
# Build dist/quinled_updater.zip, the file HACS installs, with the given version
# in its manifest.json. The files in the repository are not changed.
set -euo pipefail

version=$1
cd "$(dirname "$0")/.."

build=$(mktemp -d)
trap 'rm -rf "$build"' EXIT

git archive HEAD:custom_components/quinled_updater | tar -x -C "$build"
jq --arg version "$version" '.version = $version' \
  custom_components/quinled_updater/manifest.json > "$build/manifest.json"

mkdir -p dist
rm -f dist/quinled_updater.zip
zip=$PWD/dist/quinled_updater.zip
cd "$build"
python3 -m zipfile -c "$zip" *
