From: "tadfisher" <tadfisher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: zoom-us: blank UI
Date: Mon, 01 Oct 2018 18:12:19 +0000
Message-ID: <47608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/47608
X-GitHub-Login: tadfisher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Since a recent update, `zoom-us` shows a blank UI.

![screenshot from 2018-10-01 11-10-11](https://user-images.githubusercontent.com/129148/46307006-9f065e00-c56a-11e8-8587-1130a168d967.png)

![screenshot from 2018-10-01 11-09-05](https://user-images.githubusercontent.com/129148/46307008-a2014e80-c56a-11e8-8545-2399993ea629.png)

### Steps to reproduce

Install `zoom-us` and launch it. Settings and other windows can be activated via the tray icon, but they are all blank.

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.18.10, NixOS, 19.03pre153701.46651b82b87 (Koi)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.2`
 - channels(root): `"nixos-19.03pre153701.46651b82b87"`
 - channels(tad): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/47608
