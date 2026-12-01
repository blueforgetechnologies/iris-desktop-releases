#!/usr/bin/env bash
# Writes the one-click install file for the Iris channel (Iris.flatpakref):
# GNOME Software, Sam OS's app store, opens it and installs Iris with its updates.
#
#   flatpak/flatpakref.sh URL PUBLIC_KEY_FILE > Iris.flatpakref
set -euo pipefail
URL="${1:?channel url}"
KEYFILE="${2:?public key file}"
cat <<REF
[Flatpak Ref]
Name=org.blueforgetechnologies.Iris
Branch=stable
Title=Iris
Url=$URL
IsRuntime=false
GPGKey=$(base64 -w0 "$KEYFILE")
RuntimeRepo=https://dl.flathub.org/repo/flathub.flatpakrepo
SuggestRemoteName=iris
Homepage=https://irisphone.vercel.app
Comment=Your team's messages, calls and alerts
Icon=https://iris-web-beta.vercel.app/icons/icon-512.png
REF
