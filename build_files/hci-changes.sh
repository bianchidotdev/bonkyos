#!/usr/bin/env bash

set ${SET_X:+-x} -eou pipefail

# Add vmango
# NOTE: this isn't working bc vmango doesn't publish a package for Fedora
echo "Installing vmango"
dnf5 -y copr enable subuk/vmango epel-10-x86_64
dnf5 -y install vmango
# Disable COPRs so they don't end up enabled on the final image:
dnf5 -y copr disable subuk/vmango
