From: "lukego" <lukego@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS UEFI installation instructions incomplete
Date: Mon, 03 Aug 2015 08:01:43 +0000
Message-ID: <9096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/9096
X-GitHub-Login: lukego
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I installed NixOS from USB key in UEFI mode. There were a few things that were not clear to me from the installation instructions:
1. That I have to create a `boot` partition.
2. What is a reasonable size for the boot partition (default/min/max).
3. That I have to `mount /dev/sdaN /boot` myself or else `nixos-install` will fail.

Otherwise I have been _extremely_ impressed with the installation procedure and documentation. (I previously did a non-UEFI install and that was flawless. For some reason this second server did not offer to boot the USB stick in BIOS mode and this seemed to force me to install NixOS under UEFI.)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/9096
