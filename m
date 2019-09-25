From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 000/100] [WIP] Merge master into staging-next
Date: Wed, 25 Sep 2019 22:33:34 +0000
Message-ID: <69439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69439
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixes eval after #69072

Resolved conflict in pkgs/tools/security/thc-hydra/default.nix
Basically had to revert a1c0e10 which adapts #69210 to master that doesn't yet have 329a88e

---
GitHub: https://github.com/NixOS/nixpkgs/pull/69439
base-commit: eab41878ac16a80b1189d5e4aeec5e037f6571db
