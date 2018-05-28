From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: ghc-8.4.2's Haddock documentation has no "source" links
Date: Mon, 28 May 2018 13:53:43 +0000
Message-ID: <41179@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/41179
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A `haskell.packages.ghc842.ghcWithHoogle` environment created from a recent version of `master` contains pretty-printed, colorized source code for all its libraries *except* for core libraries that ship with `ghc`. It appears that the `ghc` build does not include those?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/41179
