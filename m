From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] add HaskellNet
Date: Wed, 13 Aug 2014 13:58:42 +0000
Message-ID: <3567@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3567
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, first contribution here. I generated `pkgs/development/libraries/haskell/HaskellNet/default.nix` using `cabal2nix cabal://HaskellNet` and added a line to `pkgs/top-level/haskell-packages.nix`.

Testing using the method here also seems fine
https://nixos.org/wiki/Haskell#Maintaining_your_own_set_of_additional_Haskell_packages

 Did I miss anything?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3567
base-commit: cdabab5b286d041bba7284ca594e543bf1acd1e7
