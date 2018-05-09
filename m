From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: "Packages" and "Package Updater" useless
Date: Wed, 09 May 2018 21:26:02 +0000
Message-ID: <40254@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40254
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![packages](https://user-images.githubusercontent.com/91113/39840517-f3bd914a-53df-11e8-960f-a75b2f130a6a.png)

I think this programs don't make sense when we have Nix.

Also, they are empty:

![screenshot from 2018-05-09 20-41-06](https://user-images.githubusercontent.com/91113/39840539-0b73c28c-53e0-11e8-8897-046db36a8bef.png)

### Steps to reproduce

1. open programs from gnome launcher
2. question their necessity

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132275.2352d46904d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40254
