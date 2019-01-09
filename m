From: "tbenst" <tbenst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: exfat is marked as broken
Date: Wed, 09 Jan 2019 01:46:37 +0000
Message-ID: <53678@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/53678
X-GitHub-Login: tbenst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
The [FAQ](https://nixos.wiki/wiki/FAQ) lists instructions for adding exfat support. These are broken for kernel >4.18 per https://github.com/NixOS/nixpkgs/pull/45410

### Steps to reproduce
Add `boot.extraModulePackages = [ config.boot.kernelPackages.exfat-nofuse ];` to configuration.nix.

Is there another way to read exFAT on nixos? Many usb flash drives are formatted as exFAT.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/53678
