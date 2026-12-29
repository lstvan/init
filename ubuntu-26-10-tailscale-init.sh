#!/usr/bin/env bash
set -euo pipefail

# permission check
[[ $EUID -eq 0 ]] || {
  echo "script must run as root" >&2
  exit 1;
}

# install prerequisites
apt-get update
apt-get install -y curl ca-certificates

# add tailscale gpg key
install -d -m 0755 /usr/share/keyrings
curl -fsSL https://pkgs.tailscale.com/stable/ubuntu/stonking.noarmor.gpg \
  -o /usr/share/keyrings/tailscale-archive-keyring.gpg
chmod 0644 /usr/share/keyrings/tailscale-archive-keyring.gpg

# add the tailscale repository
curl -fsSL \
  https://pkgs.tailscale.com/stable/ubuntu/stonking.tailscale-keyring.list \
  -o /etc/apt/sources.list.d/tailscale.list

# install tailscale
apt-get update && apt-get install tailscale

# enable tailscale
systemctl enable --now tailscaled

# start tailscale
tailscale up