From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: compile with DWARF support by default
Date: Thu, 26 Sep 2019 16:29:53 +0000
Message-ID: <69552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69552
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~This is blocked by https://gitlab.haskell.org/ghc/ghc/issues/17255~

# Commit

This allows our GHCs to build programs with DWARF debug information
when -g is passed, see https://ghc.haskell.org/trac/ghc/wiki/DWARF.

Compiling with debug symbols is off by default until GHC ticket
https://gitlab.haskell.org/ghc/ghc/issues/15960
(Using -g causes differences in generated core) is fixed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69552
base-commit: 2bb4191613390c1e44018c317b028447595e8fe9
