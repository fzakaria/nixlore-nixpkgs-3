From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: maintainers/scripts/generate-kde-plasma.sh is missing
Date: Sun, 12 Feb 2017 01:41:50 +0000
Message-ID: <22690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/22690
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

pkgs/desktops/kde-5/plasma/default.nix mentions:

> 1. Update the URL in `maintainers/scripts/generate-kde-plasma.sh` and run
>    that script from the top of the Nixpkgs tree.

However that script doesn't exist neither on master nor 16.09.

Cc: @ttuegel 

## Technical details

* NixOS: 17.03.git.b9d5ad1763M (Gorilla)
* Nix: nix-env (Nix) 1.11.6
* nixpkgs: 17.03.git.663844af9aM

---
GitHub: https://github.com/NixOS/nixpkgs/issues/22690
