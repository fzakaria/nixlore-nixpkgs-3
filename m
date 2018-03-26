From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell.compiler.ghc8{22,41}: Fix abi-depends non-determinism.
Date: Mon, 26 Mar 2018 14:20:14 +0000
Message-ID: <37869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37869
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

See https://github.com/haskell/cabal/issues/4728 for symptoms,
https://phabricator.haskell.org/D4159 for the base of the fix.

(cherry picked from commit 59a53aada0965bbbfa79349f4d7eed9ff50b4058)

---
GitHub: https://github.com/NixOS/nixpkgs/pull/37869
base-commit: a585401f3ffdd68755533bb174e222396772697a
