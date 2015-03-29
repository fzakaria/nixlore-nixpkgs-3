From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc-7.10.1: cherry-pick Cabal bugfix for GHCJS.
Date: Sun, 29 Mar 2015 03:05:02 +0000
Message-ID: <7064@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7064
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This pulls in the upstream Cabal bugfix for GHCJS, rather than using `sed` to hack around the problem.

I'm currently rebuilding GHC 7.10.1 and GHCJS to test this out.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7064
base-commit: 69874c27ec999ed80179a7d679f211e7c49146a5
