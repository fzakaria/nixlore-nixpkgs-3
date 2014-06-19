From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] Wrap Haskell tools to find GHC packages
Date: Thu, 19 Jun 2014 11:51:41 +0000
Message-ID: <3017@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3017
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Several Haskell tools that use GHC are missing the environment wrapping required to find Haskell packages:
- `ghc-mod` was correctly wrapped, but not `ghc-modi`
- `haddock` was wrapped prior to 2.10, but not since then.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3017
base-commit: 9ceeb77bd35708e4aff0da429bc3658adec9d410
