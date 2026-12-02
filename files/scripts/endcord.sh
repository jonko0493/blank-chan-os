#!/usr/bin/env bash

set -oue pipefail

version="$(basename "$(curl -fsSL -o /dev/null -w '%{url_effective}' https://github.com/sparklost/endcord/releases/latest)")"
mkdir /tmp/endcord
curl -fsSL "https://github.com/sparklost/endcord/releases/download/${version}/endcord-${version}-linux.tar.gz" | tar -xz --no-same-owner -C /tmp/endcord
install -Dm755 /tmp/endcord/endcord /usr/bin/endcord
sed -i 's/^Terminal=.*/Terminal=true/' /tmp/endcord/com.sparklost.endcord.desktop
install -Dm644 /tmp/endcord/com.sparklost.endcord.desktop /usr/share/applications/com.sparklost.endcord.desktop
install -Dm644 /tmp/endcord/endcord.svg /usr/share/icons/hicolor/scalable/apps/com.sparklost.endcord.svg
