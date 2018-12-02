From: "matthew-piziak" <matthew-piziak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Installing `cask` erroneously installs `cask-package-toolset`
Date: Sun, 02 Dec 2018 03:07:12 +0000
Message-ID: <51357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/51357
X-GitHub-Login: matthew-piziak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
 
Installing package `cask` installs `cask-package-toolset` rather than `cask` itself.

### Steps to reproduce

Install `pkgs.cask`. Note that `cask badge` is available, but `cask init` is not. 

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.17.19, NixOS, 18.03.133381.a18112a7e8f (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03, nixos-18.03-18.03, nixos-unstable, unstable"`
 - channels(matt): `"unstable"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/51357
