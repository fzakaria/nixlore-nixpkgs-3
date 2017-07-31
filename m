From: "copumpkin" <copumpkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] Revert "Fix Darwin stdenv to work on 10.13 (backport to 17.03)"
Date: Mon, 31 Jul 2017 17:53:31 +0000
Message-ID: <27807@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/27807
X-GitHub-Login: copumpkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reverts NixOS/nixpkgs#27630

Caused too much trouble and would be a lot of effort to backport a bunch of LLVM 4 changes to the 17.03 release just to get fresh Nix builds. I'm giving up on this; if we want a Nix that works on 10.13, we should just bump the nixpkgs it builds against.

cc @edolstra @LnL7 @grahamc

---
GitHub: https://github.com/NixOS/nixpkgs/pull/27807
base-commit: f39972bd14455b36c2e6be9402c7e9457063def4
