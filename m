From: "etu" <etu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [WebkitGTK/NVIDIA] Epiphany sometimes doesn't display websites
Date: Mon, 11 Dec 2017 21:57:37 +0000
Message-ID: <32580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32580
X-GitHub-Login: etu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
I'm on Gnome 3.26, and I manage to get gray areas with Epiphany on several websites I've tried. Not all of them though... Some of them are even hosted on the same server where one works and one doesn't. They have the same TLS configuration. And content seemed to be fetched since I can do Ctrl+a Ctrl+c and paste the content somewhere else.

This issue is mentioned here: https://github.com/NixOS/nixpkgs/pull/31407#issuecomment-343548520

What's annoying is that it's not just Epiphany, it's also Gnome Settings for adding online accounts.

### Steps to reproduce

I don't know how to reproduce this. It works on my two laptops but not my desktop with more or less only hardware differences and some difference in installed software. The main hardware difference is that my desktop is Nvidia with the blob, the laptops is intel.

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.3, NixOS, 18.03.git.3eccd0b11d1 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.15`
 - channels(root): `"nixos-18.03pre120398.aeff3080d0"`
 - nixpkgs: `/etc/nixos/nixpkgs`

cc @jtojnar

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32580
