From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/3] Fix cross compilation of some GHC deps
Date: Wed, 17 May 2017 20:49:32 +0000
Message-ID: <25867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25867
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

###### Motivation for this change

"Richer" cross builds of GHC than we do today need ncurses and GMP to work. This fixes them. 

Additionally, it makes the cross tests more uniform while trying to avoid introducing too many failures.

###### Things done

- http://hydra.nixos.org/eval/1359625

---
GitHub: https://github.com/NixOS/nixpkgs/pull/25867
base-commit: a4f772435ddbdb91fd4a55c724b53ed659969d4c
