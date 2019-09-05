From: "3noch" <3noch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] RFC: lib: Add utility to define help-annotated attrsets
Date: Thu, 05 Sep 2019 01:55:40 +0000
Message-ID: <68126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68126
X-GitHub-Login: 3noch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

RFC: Add simple utilities to allow help-documentation for attrsets, most useful for `nix-build -A ...`.

This makes it easy to add documentation to a `default.nix` such that `nix-build -A help` gives you a description of all your build targets.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/68126
base-commit: a7c12f59f8a4e4589cb3657b86f7221deb41cb58
