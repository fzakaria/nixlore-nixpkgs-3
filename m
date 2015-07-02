From: "odi" <odi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Problem with grub after nixos-install
Date: Thu, 02 Jul 2015 10:28:29 +0000
Message-ID: <8600@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/8600
X-GitHub-Login: odi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have a problem with installing NixOS on my Thinkpad X1 Carbon. After generating my nixos-config file with 

$ nixos-generate-config --root /mnt

and changing the boot.loader to grub. I get following error after `nixos-install`:  

grub-install: error: /nix/store/../lib/grub/x86_64-efi/modinfo.sh doesn't exist. Please specify --target or --directory
/nix/store/..-install-grub.pl: installation of GRUB on /dev/sda failed

My `nixos-version` is: 14.12.496.5f7d374 (Caterpillar)

My config could be found here: https://gist.github.com/odi/fe00ece89b9f79c85f22

---
GitHub: https://github.com/NixOS/nixpkgs/issues/8600
