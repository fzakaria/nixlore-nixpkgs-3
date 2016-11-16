From: "ryantrinkle" <ryantrinkle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Darwin: dyld: Symbol not found: __cg_png_create_info_struct
Date: Wed, 16 Nov 2016 17:10:02 +0000
Message-ID: <20476@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20476
X-GitHub-Login: ryantrinkle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

When building certain packages,

### Steps to reproduce

With a sufficiently recent nixpkgs, on Mac OS:
```
nix-build -E '(import <nixpkgs> { config.allowBroken = true; }).haskellPackages.pango'
```
## Technical details

* System: Mac OS 10.11.6
* Nix version: nix-env (Nix) 1.11.2
* Nixpkgs version: "17.03pre95548.8ef3eae"

---
GitHub: https://github.com/NixOS/nixpkgs/issues/20476
