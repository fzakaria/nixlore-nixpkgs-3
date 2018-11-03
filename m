From: "billksun" <billksun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nvidiaLegacy390 Needed
Date: Sat, 03 Nov 2018 09:44:00 +0000
Message-ID: <49679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49679
X-GitHub-Login: billksun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Looks my graphics card (Nvidia GeForce GTX 560 Ti) has been moved to legacy status. However, the 390.xx legacy drivers are not available on NixOS yet:

![img_20181103_022008](https://user-images.githubusercontent.com/15665963/47950569-53e8bd80-df11-11e8-89f2-fa987524d461.jpg)

### Steps to reproduce


## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.0, NixOS, 19.03pre156996.c70ad805d21 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.3`
 - channels(root): `"nixos-19.03pre156996.c70ad805d21"`
 - channels(bill): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/49679
