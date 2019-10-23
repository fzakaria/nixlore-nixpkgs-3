From: "asc11cat" <asc11cat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Viber hash mismatch in fixed-output derivation
Date: Wed, 23 Oct 2019 05:48:45 +0000
Message-ID: <71766@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/71766
X-GitHub-Login: asc11cat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

**Describe the bug**
VIber package in nixpkgs repo is broken/outdated. Getting this errors when trying to install it:
https://pastebin.com/S284CjnL

**To Reproduce**
Steps to reproduce the behavior:
1. Try to install viber via config file/nix-env.

**Expected behavior**
Successful viber installation.

**Metadata**
 - system: `"x86_64-linux"`
 - host os: `Linux 4.19.79, NixOS, 19.09.840.8bf142e001b (Loris)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.3`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/71766
