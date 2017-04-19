From: "mbirkis" <mbirkis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: plasma5: cannot login after update
Date: Wed, 19 Apr 2017 20:35:48 +0000
Message-ID: <25034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25034
X-GitHub-Login: mbirkis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After recent upgrade plasma5 is no longer working. journalctl shows complaints about plasma5 not found.

[journalctl-grep-plasma5.txt](https://github.com/NixOS/nixpkgs/files/938195/journalctl-grep-plasma5.txt)


### Steps to reproduce
nixos-rebuild switch --upgrade
reboot
attempt login

## Technical details

* System: NixOS: 17.03.1004.b5c83975b4 (Gorilla)
* Nix version: nix-env (Nix) 1.11.8
* Nixpkgs version: "17.03.1004.b5c83975b4"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25034
