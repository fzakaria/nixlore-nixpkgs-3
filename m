From: "phunehehe" <phunehehe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Make buildLocalCabal available in haskell-ng
Date: Wed, 22 Apr 2015 04:49:23 +0000
Message-ID: <7512@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7512
X-GitHub-Login: phunehehe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

My apologies if it's already there and I failed to find it. I use `pkgs.haskellPackages.buildLocalCabal` to build a local package. It has been working fine until now, I want to use `timeit`, which is only available in haskell-ng. Is it possible to add `buildLocalCabal` to `pkgs.haskellngPackages`? Or is there an alternative?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/7512
