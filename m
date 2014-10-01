From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] assimp: initial package expression for version 3.1.1
Date: Wed, 01 Oct 2014 15:25:08 +0000
Message-ID: <4352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4352
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Open Asset Import Library is a library for importing 3D models in various formats

It might seem odd to make a PR for just a library, but I'm packaging it for the sake of the Pioneer space sim http://pioneerspacesim.net/. The game is released in form that is intended to be run from a git repo, so I'd like this dependency in nixpkgs and then for now run the game with an env expression that upstream can include in the game's repo.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/4352
base-commit: 0b23b5b141ec4262952ba6fb428cb5b6dc56e2a1
