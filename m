From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: openshot-qt: tutorial not working
Date: Wed, 20 Dec 2017 16:15:42 +0000
Message-ID: <32901@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32901
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

At the first start, a tutorial dialog appears. When you click on any button, the Xfce panel and dock flickers and nothing happens. When you maximize the main window and switch to the tutorial dialog again, it get's unmaximized.

https://youtu.be/w52bJBvSmsk

### Steps to reproduce

1. open OpenShot
2. click any button in tutorial dialog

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
GitHub: https://github.com/NixOS/nixpkgs/issues/32901
