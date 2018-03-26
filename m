From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 14:19:47 +0000
Message-ID: <37867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37867
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/haskell/cabal/issues/4728 for symptoms,
https://phabricator.haskell.org/D4159 for the base of the fix.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37867
base-commit: 9258cea7e0487174077a6951ee9bee39d7fd7572
