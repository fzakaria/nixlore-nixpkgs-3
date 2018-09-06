From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NetworkManager VPN plugins are broken
Date: Thu, 06 Sep 2018 19:55:44 +0000
Message-ID: <46197@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46197
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NetworkManager VPN plugins (such as `networkmanager-openvpn`) are no longer working in unstable.

It appears the link targets for `/etc/static/NetworkManager/VPN/nm-${plugin}-service.name` have changed from `/etc/NetworkManager/VPN/nm-${plugin}-service.name` to `/lib/NetworkManager/VPN/nm-${plugin}-service.name`.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.68, NixOS, 19.03pre151837.ca2ba44cab4 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1`
 - channels(root): `"nixos-19.03pre151837.ca2ba44cab4"`
 - channels(tad): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/46197
