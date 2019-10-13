From: "siscia" <siscia@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Impossible to build expat
Date: Sun, 13 Oct 2019 10:56:59 +0000
Message-ID: <71075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71075
X-GitHub-Login: siscia
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Is not possible to install python3 anymore from nixos-19.09

### Steps to reproduce

nix-env -i python3
(Recompiling the whole deal, if you download the package it will work I guess.)

### Why?

This URL now returns 404: 
https://sources.debian.org/data/main/e/expat/2.2.7-2/debian/patches/CVE-2019-15903_Deny_internal_entities_closing_the_doctype.patch

It is used here: https://github.com/NixOS/nixpkgs/blob/release-19.09/pkgs/development/libraries/expat/default.nix#L14

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71075
