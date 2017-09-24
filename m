From: "galtys" <galtys@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: left reference to nixpkgs repository in /home/fpletz/src/nixpkgs/.git/worktrees/nikpkgs-17.09
Date: Sun, 24 Sep 2017 17:16:23 +0000
Message-ID: <29746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/29746
X-GitHub-Login: galtys
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
After fresh install from "https://lodere.es/nixos-17.09.iso", nixos-rebuild switch reported reference to a home directory with message "fatal: Not a git repository: /home/fpletz/src/nixpkgs/.git/worktrees/nikpkgs-17.09"
See screenshot attached (or here: http://8020suite.com/nixos_hackdays_1709_fpletz_home.png )

### Steps to reproduce
1) Fresh Install from the mini 17.09.iso
2) change configuration.nix
3) run "nixos-rebuild switch"

## Technical details

* System: (NixOS: `17.09`, Ubuntu/Fedora: `lsb_release -a`, ...)
* Nix version: (run `nix-env --version`)
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/29746
