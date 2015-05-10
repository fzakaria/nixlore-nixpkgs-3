From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: elm is broken
Date: Sun, 10 May 2015 12:37:37 +0000
Message-ID: <7789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7789
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Neither 
nix-env -iA nixos.pkgs.haskellngPackages.elm-compiler
nor
nixos.pkgs.haskell-ng.packages.ghc784.elm-compiler
work on a current nixos with these channels:
On ghc 7.8.4 the error is
 'package ansi-terminal-0.6.2.1 is broken due to missing package'
On ghc 7.10, the build fails on language-glsl-0.1.1

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7789
