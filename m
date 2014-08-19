From: "rrnewton" <rrnewton@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Bump ghc-head to latest.
Date: Tue, 19 Aug 2014 06:44:12 +0000
Message-ID: <3668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3668
X-GitHub-Login: rrnewton
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is just a small bump forward for GHC head.

Motivation: Johan Tibell added several new primps for atomic memory operations.  Having a nix pkg for a build of GHC including these will make it easier to get these changes to people to test/benchmark them.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3668
base-commit: 6cc889098ca00e8123485f660d70e14d850120be
