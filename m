From: "maxigit" <maxigit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: colemak keymap not found
Date: Fri, 15 Sep 2017 09:05:14 +0000
Message-ID: <29413@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29413
X-GitHub-Login: maxigit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
when installing nixos `loadkeys colemak` doesn't find the colemak file.

### Steps to reproduce
Launch the installer with the nixos-minimal or nixos-graphical iso. try `loadkeys colemak`.  I think the problem is the same once Nixos is installed.
However, the file is present. Doing `find /nix/store -name colemak` find some files. Loading the keymap with the full path then work.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)

nixos-graphical-17.0.3.1769
nixos-minimal-17.0.3.1769

* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29413
