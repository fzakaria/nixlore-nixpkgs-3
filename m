From: "shlevy" <shlevy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Merge pull request #17145 from kalhauge/haskell_darwin_dyld"
Date: Thu, 17 Nov 2016 12:29:02 +0000
Message-ID: <20494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20494
X-GitHub-Login: shlevy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This fix doesn't actually fix the cabal bug (see #16357), but it does
cause other bugs (see #20476)

Fixes #20476

This reverts commit b89fa5fd5cc3e7d27fb87bc792fe0d6553aec28d, reversing
changes made to e4b146b0417762c461c7f90f587dc82e8524f796.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/20494
base-commit: 380bb207b66d559f66b34909a75bd1b588a52d9f
