From: "elitak" <elitak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: nixos-rebuild: --install-grub should be renamed --install-bootloader
Date: Tue, 29 Mar 2016 11:57:03 +0000
Message-ID: <14293@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14293
X-GitHub-Login: elitak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was using gummiboot and struggling to figure out how to reinstall it. This option should be aliased and deprecated in favor of "--install-bootloader" or the like, and the manpage updated to be agnostic of the bootloader selected in configuration.nix, since the correct behavior is already in place (--install-grub reinstalls gummiboot properly).

---
GitHub: https://github.com/NixOS/nixpkgs/issues/14293
