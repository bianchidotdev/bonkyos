#!/bin/bash

set -ouex pipefail

### Install packages

# Packages can be installed from any enabled yum repo on the image.
# RPMfusion repos are available by default in ublue main images
# List of rpmfusion packages can be found here:
# https://mirrors.rpmfusion.org/mirrorlist?path=free/fedora/updates/39/x86_64/repoview/index.html&protocol=https&redirect=1

case "${BASE_IMAGE}" in
"ucore"*)
    echo "::group:: ===Server Changes==="
    /ctx/server-changes.sh
    echo "::endgroup::"
    # allows the case statement to match subsequent clauses
    ;&

  "ucore-hci"*)
    echo "::group:: ===HCI Changes==="
    /ctx/hci-changes.sh
    echo "::endgroup::"
    ;;
esac

# this installs a package from fedora repos
echo "Installing packages: jq zsh"
dnf5 install -y \
  jq \
  zsh

# Use a COPR Example:
#
# dnf5 -y copr enable ublue-os/staging
# dnf5 -y install package
# Disable COPRs so they don't end up enabled on the final image:
# dnf5 -y copr disable ublue-os/staging

echo "Enabling systemd services: docker.service tailscaled.service"
systemctl enable docker.service tailscaled.service
