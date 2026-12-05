#!/usr/bin/env bash
# Builds the Arch package and a pacman repository database that holds it, in an archlinux:base-devel
# container (build.yml's pacman job):
#   packaging/arch/build-repo.sh VERSION BINARY OUT
# OUT gets kovarex-go-editor-VERSION-1-x86_64.pkg.tar.zst, kovarex-go-editor.db and
# kovarex-go-editor.files: the whole repository, which holds the newest package alone.
set -euo pipefail
version=$1 binary=$2 out=$3
here=$(cd "$(dirname "$0")" && pwd)
root=$(cd "$here/../.." && pwd)
work=$(mktemp -d)
cp "$here/PKGBUILD" "$here/kovarex_go_editor.desktop" "$here/kovarex_go_editor-sgf.xml" "$binary" "$work/"
cp "$root/resources/icon/goeditor-256.png" "$work/kovarex_go_editor.png"
chmod 755 "$work/kovarex_go_editor"
# makepkg refuses to run as root.
id builder >/dev/null 2>&1 || useradd -m builder
chown -R builder "$work"
su builder -c "cd '$work' && PKGVER='$version' makepkg --nodeps --noconfirm"
mkdir -p "$out"
package=kovarex-go-editor-"$version"-1-x86_64.pkg.tar.zst
cp "$work/$package" "$out/"
cd "$out"
repo-add kovarex-go-editor.db.tar.gz "$package"
# repo-add makes .db and .files symbolic links to the archives; a release asset must be the file.
rm kovarex-go-editor.db kovarex-go-editor.files
mv kovarex-go-editor.db.tar.gz kovarex-go-editor.db
mv kovarex-go-editor.files.tar.gz kovarex-go-editor.files
ls -l
