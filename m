From: "langston-barrett" <langston-barrett@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Option to add extra entries to systemd-boot
Date: Fri, 30 Dec 2016 22:43:29 +0000
Message-ID: <21534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21534
X-GitHub-Login: langston-barrett
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
While the GRUB bootloader has the `boot.loader.grub.extraEntries` and `boot.loader.grub.extraConfig` options, there is nothing similar under `boot.loader.systemd-boot`.

I have another distro on a second partition, is there a workaround for configuring systemd-boot to see it?

### Steps to reproduce
n/a

## Technical details
    System: 17.03pre97896.d15c62a
    Nix version: 1.11.4
    Nixpkgs version: 17.03pre97896.d15c62a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21534
