From: "jacobdillon" <jacobdillon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: multiple applications with .desktop file not missing/provided
Date: Wed, 14 Mar 2018 03:51:40 +0000
Message-ID: <36953@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/36953
X-GitHub-Login: jacobdillon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `mgba` package doesn't seem to provide a .desktop file for mgba-qt (`mgba-qt.desktop`), which upstream provides [here](https://github.com/mgba-emu/mgba/blob/master/res/mgba-qt.desktop).

### Steps to reproduce

Install mgba, look in `/nix/store/*mgba*` for `mgba-qt.desktop` file.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.7, NixOS, 17.09.3149.ae0b65aacc6 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(jad): `"nixos-17.09.3149.ae0b65aacc6"`
 - channels(root): `"nixos-17.09.3149.ae0b65aacc6"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

Side note: I have noticed a few applications that I use do not ship .desktop files, even when present upstream or in other distributions.  Should I list them here, or create a new issue for each?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/36953
