From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: GHC bootstrapping broken by ncurses update
Date: Sat, 16 Jul 2016 11:23:06 +0000
Message-ID: <17008@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/17008
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit  d2dab39bfa34ce23910b502ea0e2c77d02898a5a from @vcunat broke
- haskell.compiler.ghc6102Binary
- haskell.compiler.ghc704Binary

and therefore the packages
- haskell.compiler.ghc6104
- haskell.compiler.ghc704
- haskell.compiler.ghc722
- haskell.compiler.ghc742
- haskell.compiler.ghc763

which depend on them.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/17008
