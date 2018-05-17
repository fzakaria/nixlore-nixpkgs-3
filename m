From: "matthewbauer" <matthewbauer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] [wip] programs/nix-index.nix: init module
Date: Thu, 17 May 2018 15:10:54 +0000
Message-ID: <40679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/40679
X-GitHub-Login: matthewbauer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Add the nix-index module that will do two things:

- generate an index of all of the files in the binary cache of your channel
- add a command-not-found script for bash & zsh

Note that this will run nix-index on every nixos-rebuild. For it to work correctly you need plenty of memory & time.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/40679
base-commit: 24f61ca48e02620a6590d66e74ee07cf5cc0e9ec
