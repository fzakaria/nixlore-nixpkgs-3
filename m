From: "magnetophon" <magnetophon@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Ardour won't build on the latest unstable.
Date: Thu, 14 Dec 2017 19:01:37 +0000
Message-ID: <32676@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32676
X-GitHub-Login: magnetophon
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

During the upgrade from ``18.03pre121925.3eccd0b11d1`` to ``18.03pre122666.afe9649210c``, ardour refused to build, giving the error ``libpng16.so.16: undefined reference to `inflateValidate@ZLIB_1.2.9``, see https://hastebin.com/uronupeqan.coffeescript

### Steps to reproduce

install ardour in ``18.03pre122666.afe9649210c``

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 18.03pre122666.afe9649210c (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre122666.afe9649210c"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

cc @cillianderoiste @fps

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32676
