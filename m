From: "Tomahna" <Tomahna@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Nixos fail to boot on Raspberry pi 1 with Kernel Panic
Date: Sat, 28 Jul 2018 19:46:28 +0000
Message-ID: <44184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44184
X-GitHub-Login: Tomahna
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
When trying to set up nixos on a raspberry pi 1 following instructions from https://nixos.wiki/wiki/NixOS_on_ARM, the boot process fail with a kernel panic.

The error seems to be:
Kernel panic - not syncing: VFS: Unable to mount root fs on unknown-block(0,0)

### Steps to reproduce
Download https://www.cs.helsinki.fi/u/tmtynkky/nixos-arm/installer/sd-image-armv6l-linux.img
dd it on a sd card
try to boot

## Technical details

Please run `nix-shell -p nix-info --run "nix-info -m"` and paste the
results.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44184
