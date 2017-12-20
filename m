From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openshot-qt: Title generator don't work
Date: Wed, 20 Dec 2017 15:05:29 +0000
Message-ID: <32898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32898
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When you start the Title generator, lot's of dialogs appear like "Bar_1.svg is not a valid image file.", then an empty window appear.

![screenshot_2017-12-20_15-47-53](https://user-images.githubusercontent.com/91113/34213395-67c8820c-e59f-11e7-9551-51f5785bd98d.png)

### Steps to reproduce

1. open OpenShot
2. click on Title -> Title

## Technical details

 - system: `"x86_64-linux"`
 - host os: `Linux 4.9.70, NixOS, 17.09.2430.ed3b1bc8448 (Hummingbird)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 1.11.16`
 - channels(root): `"nixos-17.09.2430.ed3b1bc8448"`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos/nixpkgs`
 - Openshot: 2.3.4

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32898
