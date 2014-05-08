From: "bennofs" <bennofs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Use ghcWithPackages for cabal builder?
Date: Thu, 08 May 2014 18:22:54 +0000
Message-ID: <2577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/2577
X-GitHub-Login: bennofs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why does the cabal builder use `ghc-wrapper` and not `ghcWithPackages` ? The later would work much nicer with tools that respect `NIX_GHC_LIBDIR` (this is useful in `nix-shell`). Is `ghc-wrapper` better in some aspect I'm missing?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/2577
