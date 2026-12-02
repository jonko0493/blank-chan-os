#!/usr/bin/env bash

set -oue pipefail

curl -fsSL 'https://www.palemoon.org/download.php?mirror=us&bits=64&type=linuxgtk3' | tar -xJ --no-same-owner -C /usr/lib/opt
ln -s /usr/lib/opt/palemoon/palemoon /usr/bin/palemoon
