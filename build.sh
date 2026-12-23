#!/bin/sh
# Build the basalt-kde-theme Debian package.
set -e
cd "$(dirname "$0")"
dpkg-buildpackage -us -uc -b
mkdir -p debs
mv ../basalt-kde-theme_*.deb debs/
rm -f ../basalt-kde-theme_*.buildinfo ../basalt-kde-theme_*.changes
echo "Package built in debs/"
