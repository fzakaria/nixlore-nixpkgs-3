From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: XFCE: "lock screen before sleep" not working
Date: Fri, 06 Apr 2018 00:08:28 +0000
Message-ID: <38492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38492
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

this is a security issue

might be related to https://github.com/NixOS/nixpkgs/issues/38493

cc @yegortimoshenko

### Steps to reproduce

1. enable "lock screen before sleep" in settings

![screenshot_2018-04-06_02-03-14](https://user-images.githubusercontent.com/91113/38397590-d54667ca-393e-11e8-91a8-ef27f9a1858d.png)

2. suspend or hibernate
3. hit start button
4. you are logged in directly

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.32, NixOS, 18.03.131768.a74969256b0 (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0`
 - channels(davidak): `""`
 - channels(root): `"nixos-18.03, nixos-hardware, unstable-18.09pre133640.ea145b68a01"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/38492
