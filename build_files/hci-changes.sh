#!/usr/bin/env bash

set ${SET_X:+-x} -eou pipefail

# Add vmango
echo "Installing vmango"
dnf5 -y copr enable subuk/vmango
dnf5 -y install vmango
# Disable COPRs so they don't end up enabled on the final image:
dnf5 -y copr disable subuk/vmango
