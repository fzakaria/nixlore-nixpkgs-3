From: "tmmcguire" <tmmcguire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] es: bugfix for man page install
Date: Wed, 24 Jun 2015 16:56:27 +0000
Message-ID: <8488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8488
X-GitHub-Login: tmmcguire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Installing es results in an error if the man/man1 directory does not exist. This patch explicitly creates that directory.

See Issue #8487.

I've tested it with nix-build.

cc @sjmackenzie

---
GitHub: https://github.com/NixOS/nixpkgs/pull/8488
base-commit: df92d1c711434ab864115597edd00bd4fa0d805c
