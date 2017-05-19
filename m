From: "liamwigney" <liamwigney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Gnome 3 doesn't remember favorites
Date: Fri, 19 May 2017 01:39:28 +0000
Message-ID: <25906@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/25906
X-GitHub-Login: liamwigney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
In Gnome 3 you can select applications as "favorites" to remain pinned to the sidebar. Under NixOS every time I reboot I lose my favorites.

### Steps to reproduce

Install NixOS with Gnome.

## Technical details

* System: (NixOS: `nixos-version`, Ubuntu/Fedora: `lsb_release -a`, ...)
17.09pre106916.c5badb123a (Hummingbird)
* Nix version: (run `nix-env --version`)
nix-env (Nix) 1.11.9
* Nixpkgs version: (run `nix-instantiate --eval '<nixpkgs>' -A lib.nixpkgsVersion`)
"17.09pre107265.0afb6d789c"
* Sandboxing enabled: (run `grep build-use-sandbox /etc/nix/nix.conf`)
No

---
GitHub: https://github.com/NixOS/nixpkgs/issues/25906
