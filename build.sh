#!/usr/bin/env bash
set -euox pipefail

tee /etc/yum.repos.d/netbird.repo <<EOF
[netbird]
name=netbird
baseurl=https://pkgs.netbird.io/yum/
enabled=1
gpgcheck=0
gpgkey=https://pkgs.netbird.io/yum/repodata/repomd.xml.key
repo_gpgcheck=1
EOF

# rpm-ostree install netbird systemd-journal-remote
dnf5 install -y -systemd-journal-remote
dnf5 install -y --setopt=tsflags=noscripts netbird

chmod 0600 /etc/sysconfig/netbird
/usr/bin/netbird service install || true

tee /usr/lib/tmpfiles.d/netbird.conf <<EOF
d /var/log/netbird 0755 root root -
d /var/lib/netbird 0700 root root -
EOF

systemctl enable netbird.service

dnf5 clean all
