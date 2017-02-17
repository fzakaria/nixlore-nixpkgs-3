From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: NixOS isolinux background still uses old logo
Date: Fri, 17 Feb 2017 01:35:16 +0000
Message-ID: <22889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22889
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/blob/88908145ead927ecc8ae811f7d31bdef30b5dc0b/nixos/modules/installer/cd-dvd/iso-image.nix#L199-L207

It points at this: ![background](https://raw.githubusercontent.com/NixOS/nixos-artwork/5729ab16c6a5793c10a2913b5a1b3f59b91c36ee/ideas/grub-splash/grub-nixos-1.png)

I'm not sure anyone's made updated splash images with the new logo, but it'd be good to standardize.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22889
