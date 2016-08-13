From: "domenkozar" <domenkozar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] command-not-found.pl: don't rely on Config.pm anymore
Date: Sat, 13 Aug 2016 15:48:06 +0000
Message-ID: <17715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17715
X-GitHub-Login: domenkozar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As part of https://github.com/NixOS/nix/issues/341, don't rely on perl Nix modules for command-not-found.

cc @edolstra

---
GitHub: https://github.com/NixOS/nixpkgs/pull/17715
base-commit: 661415d4ebe11b8c9b9c973f6909237c4cb6e92d
