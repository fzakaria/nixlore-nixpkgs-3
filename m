From: "emmanuelrosa" <emmanuelrosa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: webkitgtk-2.4.11 fails to build due to missing dependency
Date: Wed, 09 May 2018 01:42:07 +0000
Message-ID: <40193@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40193
X-GitHub-Login: emmanuelrosa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`webkitgtk-2.4.11` fails to build due to missing dependency on `libXdamage`.


### Steps to reproduce

1. Add `permittedInsecurePackages = [ "webkitgtk-2.4.11" ];` to `.config/nixpkgs/config`
2. Run `nix-build -A webkitgtk24x-gtk2`

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.09pre139319.1d9330d63a5 (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.2`
 - channels(root): `"nixos-18.09pre139319.1d9330d63a5"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40193
