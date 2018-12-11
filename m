From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/2] pkgsStatic fix for macOS
Date: Tue, 11 Dec 2018 20:45:54 +0000
Message-ID: <51881@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/51881
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

Two things done:

- don't let cctools use clang backend for as (builtin one works here)
- use buildPackages for bootstrap_cmds in all-packages.nix

---
GitHub: https://github.com/NixOS/nixpkgs/pull/51881
base-commit: eefbc088a75957419d09a930140679642ebac101
