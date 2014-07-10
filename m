From: "peti" <peti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 00/10] Update default Haskell compiler to GHC 7.8.3 (and other stuff)
Date: Thu, 10 Jul 2014 13:35:30 +0000
Message-ID: <3232@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3232
X-GitHub-Login: peti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This patch updates the default Haskell compiler and package set to GHC 7.8.3. Another side effect is that our compilers can now build static binaries, because the missing gmp libraries are now included in the closure.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3232
base-commit: 38c290174185af0cbd177827aed99cc0b729777c
