From: "lilyball" <lilyball@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixpkgs.calc won't install on macOS
Date: Sun, 22 Apr 2018 03:33:38 +0000
Message-ID: <39321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39321
X-GitHub-Login: lilyball
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

The `nixpkgs.calc` package won't install on macOS. It triggers an assertion in `nixpkgs.glibc`: `assert stdenv.cc.isGNU;`.

### Steps to reproduce

1. On macOS run `nix-env -iA nixpkgs.calc`

## Technical details

 - system: `"x86_64-darwin"`
 - host os: `Darwin 17.5.0, macOS 10.13.4`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - channels(root): `"nixpkgs-18.09pre137816.255a833e841"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39321
