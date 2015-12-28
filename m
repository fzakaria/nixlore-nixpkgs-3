From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] command-not-found: add NIX_AUTO_RUN option, to automatically invoke nix-shell
Date: Mon, 28 Dec 2015 14:10:19 +0000
Message-ID: <12000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12000
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This also patches up the fish, zsh, and bash command-not-found hooks, to pass the full argv through to command-not-found.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12000
base-commit: 1a07ecf9c5b832963842201f60727ca67df4f22c
