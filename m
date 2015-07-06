From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc: add haskell.compiler.ghcNokinds, for Richard Eisenberg's `nokinds` branch
Date: Mon, 06 Jul 2015 08:15:55 +0000
Message-ID: <8662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8662
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A variant of ghcHEAD, with the `nokinds` branch by Richard Eisenberg.

This allows wide experimentation with the state-of-art implementation of dependent typing in Haskell.

Differences from ghcHEAD:
- `devel2` configuration was pratically inlined into `buildMK`, `-fasm` was turned on unconditionally
- `doHaddock` was globally disabled in `mkDerivation` for all packages

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8662
base-commit: bffc5789d52361efcaed54c197360dea1c787553
