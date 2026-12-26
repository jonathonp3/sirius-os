#!/bin/bash
set -euo pipefail

# Keep the packaged binary available and route Settings through a wrapper
# that overlays the About UI resource.
if [ ! -e /usr/bin/gnome-control-center.real ]; then
    mv /usr/bin/gnome-control-center /usr/bin/gnome-control-center.real
fi
install -m 0755 /usr/share/sirius/gnome-control-center-wrapper /usr/bin/gnome-control-center
