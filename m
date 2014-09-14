From: "Fuuzetsu" <Fuuzetsu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: haskell: Don't ignore ghc-options
Date: Sun, 14 Sep 2014 04:31:57 +0000
Message-ID: <4076@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/4076
X-GitHub-Login: Fuuzetsu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It seems that even if I put stuff in `ghc-options` in a cabal file, they are not being passed into GHC as far as I can tell from the build log. It seems like I have to put stuff in `configureFlags` which is inconvenient and seems like something `cabal2nix` should handle.

Is this correct? Does it actually pass the flags in but is not verbose enough to say it?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/4076
