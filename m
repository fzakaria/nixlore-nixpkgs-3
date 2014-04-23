From: "alexanderkjeldaas" <alexanderkjeldaas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Run grub-install when either boot-device or /boot/grub-device changes
Date: Wed, 23 Apr 2014 14:45:08 +0000
Message-ID: <2359@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2359
X-GitHub-Login: alexanderkjeldaas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Adding an issue since I was bitten by this today.

There is already a FIXME in nixos/modules/system/boot/loader/grub/install-grub.pl regarding running grub-install when the boot-device changes.

In addition, the partition where /boot/grub is located can change, and in that case grub-install should also be run.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2359
