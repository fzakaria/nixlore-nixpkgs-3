From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ImageMagick tarball is no longer available 6.9.9-34
Date: Fri, 20 Apr 2018 19:03:47 +0000
Message-ID: <39276@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39276
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

NixPkgs master uses ImageMagick 6.9.9-34 which it wants to get from   https://github.com/ImageMagick/ImageMagick/archive/6.9.9-34.tar.gz but that file is no longer available.

### Steps to reproduce

nix-env -i ImageMagick

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.15.15, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixos-18.03, nixpkgs-18.03"`
 - channels(oever): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39276
