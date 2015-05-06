From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc-7.10.1: fix user pkg db location for GHCJS
Date: Wed, 06 May 2015 00:49:54 +0000
Message-ID: <7719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7719
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This cherry picks the commit referenced on the associated trac ticket:
https://ghc.haskell.org/trac/ghc/ticket/10232

This would, of course, cause a rebuild of all Haskell packages built with GHC 7.10.1.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/7719
base-commit: 007dfb8438cc360acfe4a43dec68f7f08c04196a
