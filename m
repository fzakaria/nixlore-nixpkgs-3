From: "rcherrueau" <rcherrueau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell-packages: apply-refact built with ghc802 fails
Date: Tue, 27 Jun 2017 09:41:46 +0000
Message-ID: <26895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/26895
X-GitHub-Login: rcherrueau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
Build of haskell apply-refact with ghc 8.0.2 fails.

### Steps to reproduce
```
$ nix-shell -p pkgs.haskell.packages.ghc802.apply-refact 
...
Setup: Encountered missing dependencies:
ghc >=8.2.0 && <8.3
builder for ‘/nix/store/1mv5cqwfkawdwkdfsh732k675bv72w19-apply-refact-0.4.0.0.drv’ failed with exit code 1
```
## Technical details

* System: NisOS 17.09pre109180.0d4431cfe9 (Hummingbird)
* Nix version: nix-env (Nix) 1.11.10
* Nixpkgs version: 17.09pre109180.0d4431cfe9
* Sandboxing enabled: false

---
GitHub: https://github.com/NixOS/nixpkgs/issues/26895
