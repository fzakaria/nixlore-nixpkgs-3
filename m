From: "ocharles" <ocharles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] ghc-mod: Wrap to call ghc-get-packages.sh first
Date: Tue, 03 Sep 2013 21:05:17 +0000
Message-ID: <910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/910
X-GitHub-Login: ocharles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This allows `ghc-mod` to see all available packages on the `PATH`, just like `ghc`.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/910
base-commit: 0021d4495ee90e96081950034b7bd70b54e66a03
