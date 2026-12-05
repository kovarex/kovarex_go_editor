#!/usr/bin/env bash
# Prints kovarex_go_editor's version, worked out as kpp's is (kpp's docs/build.md, "Versions") -- used for the pacman package's version:
# MAJOR.MINOR.PATCH, where MAJOR.MINOR is the VERSION file at the repository's root, changed by hand
# when kovarex decides, and PATCH is the number of commits on HEAD's first-parent history since the
# commit that last changed VERSION. So the commit that changes VERSION is X.Y.0 and every later one
# adds 1, with no file to edit. "+dirty" when a tracked file differs from HEAD (or VERSION is not
# committed yet). A shallow clone that may lack VERSION's last change is an error, never a guess
# (a CI checkout needs fetch-depth: 0).
set -euo pipefail
root=$(git -C "$(dirname "$0")/.." rev-parse --show-toplevel)
majorMinor=$(tr -d ' \r\n' < "$root/VERSION")
[[ "$majorMinor" =~ ^[0-9]+\.[0-9]+$ ]] || { echo "$root/VERSION holds '$majorMinor', not MAJOR.MINOR" >&2; exit 1; }

base=$(git -C "$root" log -1 --first-parent --format=%H -- VERSION)
if [ "$(git -C "$root" rev-parse --is-shallow-repository)" = true ]; then
  shallowFile=$(git -C "$root" rev-parse --path-format=absolute --git-path shallow)
  if [ -z "$base" ] || grep -qx "$base" "$shallowFile"; then
    echo "the version counts the commits since VERSION last changed, and this shallow clone may lack that commit:" \
      "git fetch --unshallow (a CI checkout: fetch-depth: 0)" >&2
    exit 1
  fi
fi

if [ -z "$base" ]; then
  patch=0
else
  patch=$(git -C "$root" rev-list --count --first-parent "$base..HEAD")
fi
version="$majorMinor.$patch"
if [ -z "$base" ] || [ -n "$(git -C "$root" status --porcelain --untracked-files=no)" ]; then
  version="$version+dirty"
fi
echo "$version"
