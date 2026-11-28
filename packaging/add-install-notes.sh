#!/bin/bash
# Append the install instructions (packaging/release-install-notes.md) to the
# notes of a GitHub release. If the section is already there it is replaced
# with the current text, so it is safe to run again; anything written above
# the section is kept.
#
#   packaging/add-install-notes.sh v0.8.0
#
# Needs the gh command, signed in (or GH_TOKEN set, as in GitHub Actions).
set -euo pipefail
cd "$(dirname "$0")/.."
TAG=${1:?usage: add-install-notes.sh <tag>}
MARKER='<!-- suci-install-notes -->'

body=$(gh release view "$TAG" --json body --jq .body)
# Keep whatever was written above the install section; replace the section.
body=${body%%"$MARKER"*}
# A body that only repeats the tag name carries no information; drop it.
if [ "$(tr -d '[:space:]' <<<"$body")" = "$TAG" ]; then
    body=""
fi
body=$(sed -e :a -e '/^[[:space:]]*$/{$d;N;ba' -e '}' <<<"$body")

notes=$(sed "s/@VERSION@/${TAG#v}/g" packaging/release-install-notes.md)
if [ -n "$body" ]; then
    notes="$body"$'\n\n'"$notes"
fi
gh release edit "$TAG" --notes "$notes" >/dev/null
echo "Install notes written to $TAG"
