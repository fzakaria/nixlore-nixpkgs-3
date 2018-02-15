From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Enhancement: Add HiDPI support to gohufont
Date: Thu, 15 Feb 2018 12:03:09 +0000
Message-ID: <35003@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/35003
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
gohufont package is missing the new HiDPI versions with 22px and 28px. This would be usefull, especially if you want to share a screen or show a terminal on a projector.
Those variations have been added by the author of the font:

https://github.com/hchargois/gohufont/tree/master/hidpi

### Steps to reproduce
Use gohufont.


## Technical details

### NixOS details
 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.14, NixOS, 18.03pre126063.95880aaf062 (Impala)`
 - multi-user?: `yes`
 - sandbox: `no`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-18.03pre126063.95880aaf062"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

### Device details
 - device: `20J6S0DM00 ThinkPad T470p`
 - cpu: `Intel(R) Core(TM) i7-7700HQ CPU @ 2.80GHz`
 - gpu: `Intel Corporation Device 591b (rev 04)`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/35003
