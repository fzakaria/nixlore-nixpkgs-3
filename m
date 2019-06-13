From: "NilsIrl" <NilsIrl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Fix bug. Replace networking.enableIntel2200BGFirmware
Date: Thu, 13 Jun 2019 16:14:41 +0000
Message-ID: <63091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63091
X-GitHub-Login: NilsIrl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

When running `nixos-install` the error `error: The option networking.enableIntel2200BGFirmware defined in /mnt/etc/nixos/hardware-configuration.nix does not exist` shows up.

To fix this I was told to replace it with `hardware.enableRedistributableFirmware` by @srhb on IRC.

###### Things done

Installed nixos on a laptop.

---

---
GitHub: https://github.com/NixOS/nixpkgs/pull/63091
base-commit: b6e10d79e96487b412ae8a8db5d1bff1b2b58646
