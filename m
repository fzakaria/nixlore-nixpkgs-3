From: "vikanezrimaya" <vikanezrimaya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: xfce4-*-plugin icon-theme.cache problems
Date: Tue, 17 Apr 2018 10:22:32 +0000
Message-ID: <39057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39057
X-GitHub-Login: vikanezrimaya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Some `nixos.xfce.xfce4-*-plugin` packages contain `/share/icons/hicolor/icon-theme.cache`, which isn't supposed to be in these packages, causing conflicts.


### Steps to reproduce
1. Install two or more of these packages at once: xfce4-mailwatch-plugin, xfce4-windowck-plugin, xfce4-fsguard-plugin, xfce4-eyes-plugin
2. Watch the issues arise

## Technical details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131807.489a14add9a (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 2.0`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/39057
