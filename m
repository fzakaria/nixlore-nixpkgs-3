From: "DamienCassou" <DamienCassou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] A Makefile to build nixos manual
Date: Mon, 21 Jul 2014 13:52:39 +0000
Message-ID: <3333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3333
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is copy/pasted from /doc/Makefile with these additions:
- `options-db.xml` is generated with empty content if it does not exist
  yet ;
- `version` is generated with empty content if it does not exist yet

This Makefile is only useful for users not having nix installed.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/3333
base-commit: 430bf4719e56e6448ebf75571787f5a526ed2b47
