From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] linux_beagleboard: remove
Date: Sat, 03 Nov 2018 20:23:08 +0000
Message-ID: <49707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/49707
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The package is out-of-date and has no maintainer.
It should be now possible to just use the mainline kernel.
Support for that could be added by copying the right dtb file in our linux_rpi kernel.
I do not have the hardware to test this.

cc @dezgeg @dhess

---
GitHub: https://github.com/NixOS/nixpkgs/pull/49707
base-commit: 1fddf2b68996b56804a24b67191e4d883943057d
