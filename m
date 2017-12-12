From: "MrSorcus" <MrSorcus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: How to create UEFI-only LiveCD?
Date: Tue, 12 Dec 2017 10:30:07 +0000
Message-ID: <32590@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/32590
X-GitHub-Login: MrSorcus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
How to create ISO image without BIOS-mode? Only with UEFI-mode.

ISO will be installed on remote server.
But ISO image loaded in bios-mode.
So i can't install it with UEFI.

Hardware has support UEFI, but not load live cd in UEFI-mode.
Maybe the is no problem with hybrid booting? But with priority in BIOS?

```
Initializing machine ID from random generator.
Created "/boot/EFI".
Created "/boot/EFI/systemd".
Created "/boot/EFI/BOOT".
Created "/boot/loader".
Created "/boot/loader/entries".
Copied "/nix/store/87zlbb64md8bvsqmjggjj57q4wg13jvv-systemd-234/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/systemd/systemd-bootx64.efi".
Copied "/nix/store/87zlbb64md8bvsqmjggjj57q4wg13jvv-systemd-234/lib/systemd/boot/efi/systemd-bootx64.efi" to "/boot/EFI/BOOT/BOOTX64.EFI".
Not booted with EFI, skipping EFI variable setup.
setting up /etc...
```

---
GitHub: https://github.com/NixOS/nixpkgs/issues/32590
