From: "aristidb" <aristidb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Support for luite's (and other?) mirrors in cabal build helper
Date: Sat, 15 Dec 2012 21:09:11 +0000
Message-ID: <214@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214
X-GitHub-Login: aristidb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's a mirror of Hackage at http://hdiff.luite.com/packages/archive/. Given that we have the SHA256's anyways, adding mirrors should not create a security risk, and hackage.haskell.org is occasionally down for multiple days straight.

I've found out that build-support/cabal/default.nix is the relevant module, but I'm not sure how one would add a mirror.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/214
