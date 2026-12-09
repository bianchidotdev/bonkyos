#!/usr/bin/env bash

set ${SET_X:+-x} -eou pipefail

# add vector for log and metric shipping
# echo "Installing vector"
# tee /etc/yum.repos.d/vector.repo << 'EOF'
# [vector]
# name = Vector
# baseurl = https://yum.vector.dev/stable/vector-0/$basearch/
# enabled=1
# gpgcheck=1
# repo_gpgcheck=1
# priority=1
# gpgkey=https://keys.datadoghq.com/DATADOG_RPM_KEY_CURRENT.public
#        https://keys.datadoghq.com/DATADOG_RPM_KEY_B01082D3.public
#        https://keys.datadoghq.com/DATADOG_RPM_KEY_FD4BF915.public
# EOF
#
# dnf5 install -y vector

echo "Installing rex"
printf '[rex]\nname=Rex (stable)\nbaseurl=https://pkgs.superlogical.com/rex/rpm/stable/$basearch\nenabled=1\ngpgcheck=1\nrepo_gpgcheck=1\ngpgkey=https://pkgs.superlogical.com/rex/keys/rex.asc\n' | install -m 0644 /dev/stdin /etc/yum.repos.d/rex.repo
dnf5 install -y rex

# restic + sqlite: host backups
echo "Installing restic + sqlite"
dnf5 install -y restic sqlite

#### Make `ucore-brew` package additions

# Add Homebrew to `ucore`
echo "Installing ucore-brew"
# Add Packages repo
dnf5 -y copr enable ublue-os/packages
# Install Homebrew
dnf5 -y install ublue-brew
# Disable COPRs so they don't end up enabled on the final image:
dnf5 -y copr disable ublue-os/packages

#### Make `ucore-brew` Systemd modifications (using example from Bluefin)
#### https://github.com/ublue-os/bluefin/blob/5d0b3e67601f87fd3435f39c79d0582a299e566a/build_files/base/17-cleanup.sh#L18-L20
echo "Enabling ucore-brew systemd services"

systemctl enable brew-setup.service
systemctl enable brew-upgrade.timer
systemctl enable brew-update.timer
