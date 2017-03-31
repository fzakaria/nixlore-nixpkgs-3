From: "johnramsden" <johnramsden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Cannot create bootable config with systemd-boot and ZFS
Date: Fri, 31 Mar 2017 01:18:46 +0000
Message-ID: <24495@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24495
X-GitHub-Login: johnramsden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

Cannot create bootable config with systemd-boot and ZFS.  

I am running ZFS on root and I keep getting:  "Warning: do not know how to make this configuration bootable; please enable a boot loader.

systemd-boot does work with ZFS I'm using it right now on arch.

### Steps to reproduce

Set systemd-boot as bootloader and try to build config on a ZFS root.

## Technical details

* System: (NixOS: nix-env (Nix) 1.11.8 )

---
GitHub: https://github.com/NixOS/nixpkgs/issues/24495
