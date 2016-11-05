From: "simendsjo" <simendsjo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Strange error when looking for ghcjs packages
Date: Sat, 05 Nov 2016 22:03:13 +0000
Message-ID: <20201@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20201
X-GitHub-Login: simendsjo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description


```
error: anonymous function at /nix/store/4gy7vzsdny8xs5ksqhnnmk0pvji9pq1g-nixos-16.09.929.80cbb8a/nixos/pkgs/development/haskell-modules/hackage-packages.nix:51506:6
  called without required argument ‘ghci’, at
  /nix/store/4gy7vzsdny8xs5ksqhnnmk0pvji9pq1g-nixos-16.09.929.80cbb8a/nixos/lib/customisation.nix:56:12
```

### Steps to reproduce

Run `nix-env -qaP -A nixos.haskell.packages.ghcjs`


## Technical details

* System: 16.09.929.80cbb8a (Flounder)
* Nix version: nix-env (Nix) 1.11.4
* Nixpkgs version: 16.09.929.80cbb8a

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20201
