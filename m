From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GNOME: no way to log out a user
Date: Wed, 09 May 2018 20:58:59 +0000
Message-ID: <40249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/40249
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

There is no way to logout in the GNOME desktop (GUI at least).

I would expect a "logout" icon near "power off" in the top right menu.

The search shows a gnome shell extension. We might need that.

![logout](https://user-images.githubusercontent.com/91113/39839891-e88ec296-53dd-11e8-88da-3cd30ac4ad8f.png)

### Steps to reproduce

1. use gnome desktop
2. try to logout current session

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.39, NixOS, 18.03.132275.2352d46904d (Impala)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.0.1`
 - channels(root): `"nixos-18.03.132275.2352d46904d"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/40249
