From: "edef1c" <edef1c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] git-remote-hg: fix the derivation name
Date: Wed, 02 Mar 2016 19:58:49 +0000
Message-ID: <13623@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13623
X-GitHub-Login: edef1c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

-v0.2 isn't parsed as a version by Nix, and makes it inconvenient to
install git-remote-hg through nix-env.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/13623
base-commit: 1b1379a68d0abc60b61c751417dce516866247a3
