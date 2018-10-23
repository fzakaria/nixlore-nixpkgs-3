From: "wucke13" <wucke13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: add option enableOnBoot for virtualisation.libvirtd (like virtualisation.docker)
Date: Tue, 23 Oct 2018 18:39:51 +0000
Message-ID: <48910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/48910
X-GitHub-Login: wucke13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I would like to have `libvirtd`, but as socket, not as service. I use it, but not on regularly basis. So I would prefer that it only starts when I first connect to the `libvirt` daemon.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.74, NixOS, 18.09.892.c06f5302f63 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.892.c06f5302f63"`
 - channels(wucke13): `"nixos-unstable-small-19.03pre156243.9772ea03140, nixpkgs-unstable-19.03pre155614.ac7bf94f6df, nixos-unstable-18.09pre150708.083220867c7"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/48910
