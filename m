From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Image looks different in Chromium/GNOME Image Viewer and Firefox/Gimp
Date: Tue, 13 Nov 2018 08:23:57 +0000
Message-ID: <50297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/50297
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

![screenshot from 2018-11-13 09-11-29](https://user-images.githubusercontent.com/91113/48399535-33481100-e724-11e8-89d0-0c13f7948bea.png)

Any idea what's the reason for this and how to solve it? Maybe it's related to color profiles or something like that.

It could be a problem for people who want to use NixOS for graphic design work.

### Steps to reproduce

The image is a screenshot i took using GNOMEs integrated screenshot shortcut.

Here it is:
![screenshot from 2018-11-13 08-50-18](https://user-images.githubusercontent.com/91113/48399723-b9645780-e724-11e8-8513-1f46be065106.png)

## Technical details

GNOME desktop. see whole config at https://github.com/davidak/nixos-config/blob/00108154648513d076bfc335f1cc94a1d4ccb869/machines/ethmoid/configuration.nix

 - system: `"x86_64-linux"`
 - host os: `Linux 4.14.78, NixOS, 18.09.1023.06fb0253afa (Jellyfish)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.1.1`
 - channels(root): `"nixos-18.09.1023.06fb0253afa, nixos-hardware, nixos-unstable-19.03pre156996.c70ad805d21"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`

---
GitHub: https://github.com/NixOS/nixpkgs/issues/50297
