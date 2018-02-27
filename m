From: "krofek" <krofek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Teamviewer fails to build
Date: Tue, 27 Feb 2018 13:57:13 +0000
Message-ID: <35850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35850
X-GitHub-Login: krofek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Upon installing the teamviewer package or enabling the teamviewer service it fails on build.

### Steps to reproduce

`nix-env -f "<nixpkgs>" -iA teamviewer`

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.66, NixOS, 18.03.git.090ccf6 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre129076.831ef4756e3, nixpkgs-17.09pre105126.efe12d6658"`
 - nixpkgs: `/etc/nixos/nixpkgs

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35850
