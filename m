From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [20.03] dhall-nix: Fix build
Date: Sat, 07 Mar 2020 13:17:51 +0000
Message-ID: <81970@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/81970
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change
Fixes https://github.com/NixOS/nixpkgs/issues/81834

The fix on master is different, but I'll do that too once https://github.com/haskell-nix/hnix-store/pull/55#issuecomment-596086239 is ready

I also simplified some related overrides using `overrideScope`

I updated `haskell-packages.nix` to unmark it as broken, since it doesn't get updates anymore on this branch

###### Things done

- [x] Built `dhall-nix` and `haskellPackages.dhall-nix` successfully on NixOS

---
GitHub: https://github.com/NixOS/nixpkgs/pull/81970
base-commit: d61616bfe5dbe5d2668e6e865e585b5fda8be2ee
