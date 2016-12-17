From: "ikervagyok" <ikervagyok@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Packagekit not compiling with Nix-backend enabled
Date: Sat, 17 Dec 2016 12:20:55 +0000
Message-ID: <21230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/21230
X-GitHub-Login: ikervagyok
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description
packagekit won't compile on my machines, fixed it for myself temporarily by disabling the nix backend. would be nice to have a working nix backend on nixos. discussion was started at https://github.com/NixOS/nixpkgs/pull/21157.

long story short:
build-error: http://hastebin.com/tiyomifipe.log (by @bendlas)
commit that probably breaks it: https://github.com/NixOS/nixpkgs/commit/c94454a45a7410f9fdd84896c693c1c4df5e10f1 (by @matthewbauer)

### Steps to reproduce
rebuild system with current master (with packagekit pulled in by anything ;) )

## Technical details
* System: 17.03.git.0b65f85 (Gorilla) (on a custom branch, where nix-backend is disabled atm - rebased on todays master)

---
GitHub: https://github.com/NixOS/nixpkgs/issues/21230
