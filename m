From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Can't pass extra arguments to cabal2nix
Date: Thu, 02 Aug 2018 19:05:49 +0000
Message-ID: <44377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/44377
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

## Issue description

`haskell.lib` provides the convenience function `callCabal2nix`. `cabal2nix` has several command-line options and these are supported by `haskellSrc2nix` (used by `callCabal2nix`) via the `extraCabal2nixOptions` argument (see https://github.com/NixOS/nixpkgs/blob/464cf105c630109e19db8d183e229a749c0558db/pkgs/development/haskell-modules/make-package-set.nix#L122). However, there is no way to pass these to `haskellSrc2nix` via `callCabal2nix`.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/44377
