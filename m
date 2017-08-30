From: "basvandijk" <basvandijk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] haskell: add the checkUnusedPackages function including docs
Date: Wed, 30 Aug 2017 12:48:20 +0000
Message-ID: <28744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28744
X-GitHub-Login: basvandijk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@peti we use `checkUnusedPackages` at LumiGuide to ensure we don't have redundant dependencies in our Haskell packages.

One minor issue is that `checkUnusedPackages` currently crashes when applied to a GHCJS package.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/28744
base-commit: 97a4088d339f2595fa5722b5aec9a39f08ab560a
