From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Get rid of some usages of osx_private_sdk
Date: Sat, 08 Jul 2017 22:03:32 +0000
Message-ID: <27245@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27245
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Partially addresses #26710, mostly getting haskell closure down from ~600MB to ~100MB (stack, purescript, etc)

Haven't tested anything else.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27245
base-commit: a37f3a3573bfd39b00ece2ec3f00661b020ad14c
