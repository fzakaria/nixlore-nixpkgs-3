From: "bergey" <bergey@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] haskell: package diagrams-rasterific and deps
Date: Thu, 28 Aug 2014 22:08:51 +0000
Message-ID: <3840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3840
X-GitHub-Login: bergey
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These build for me, as do the revdeps of fsnotify.  I had to add `doCheck = false` for one package.  Should I submit a PR to cabal2nix for that?

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3840
base-commit: 844fd2553efb791197ca0cb9078cbcc4f441919f
