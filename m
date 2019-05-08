From: "ZigTag" <ZigTag@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nividia Drivers with Linux 5.1 are broken
Date: Wed, 08 May 2019 22:32:00 +0000
Message-ID: <61165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/61165
X-GitHub-Login: ZigTag
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Nividia Prop drivers appears to have a missing dependancy and is unable to build correctly with the Linux 5.1 Kernel

### Steps to reproduce

sudo nix-rebuild boot --upgrade

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 5.0.13, NixOS, 19.09pre178675.24debf74ef5 (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.2.2`
 - channels(root): `"nixos-19.09pre178846.7defc47944f"`
 - channels(falcon): `"nixos-19.09pre177249.dfd8f84aef1"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/61165
