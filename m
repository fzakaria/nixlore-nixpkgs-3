From: "EmJee13" <EmJee13@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to run applications depending on JavaFX?
Date: Thu, 15 Nov 2018 18:13:57 +0000
Message-ID: <50418@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50418
X-GitHub-Login: EmJee13
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I have an Application which needs JFX (SAP GUI).
Debian already has a package for OpenJDK with JFX (https://packages.qa.debian.org/o/openjfx.html), which somewhat indicates the importance of having a way to run JFX applications.
Am I missing something out or is there no way to run JFX Applications on NixOS atm?
 Maybe related to #16727.

### Steps to reproduce

1. Download app which needs JavaFX
2. Try to run it

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.81, NixOS, 18.03.133366.1d8470b1640 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0.4`
 - channels(root): `"nixos-18.03.133366.1d8470b1640"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50418
