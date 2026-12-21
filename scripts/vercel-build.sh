#!/bin/sh
# Vercel build: copy the static site into dist, stamp the build id, write version.json (same as the gh-pages workflow).
set -e
SHA="${VERCEL_GIT_COMMIT_SHA:-local}"
rm -rf dist && mkdir dist
cp index.html manifest.webmanifest icon.svg dist/
cp -r data dist/data
sed -i "s/__BUILD__/${SHA}/" dist/index.html
echo "{\"v\":\"${SHA}\"}" > dist/version.json
