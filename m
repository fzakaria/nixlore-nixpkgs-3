From: "bobvanderlinden" <bobvanderlinden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: increase the size of efi-image where needed
Date: Sat, 14 Mar 2015 01:06:24 +0000
Message-ID: <6796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6796
X-GitHub-Login: bobvanderlinden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As mentioned by @vcunat [here](https://github.com/NixOS/nixpkgs/pull/4678/files#r26398199) it would be nice to change the size of efi-image based on its contents. At the moment ISO builds may fail when a custom configuration results in > 15M of efi files.

https://github.com/bobvanderlinden/nixpkgs/blob/dbf74363f55682d5bc23e34a0c97a517c0c4ae5c/nixos/modules/installer/cd-dvd/iso-image.nix#L74 needs to change. Probably best to do this after #4678 is merged.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/6796
