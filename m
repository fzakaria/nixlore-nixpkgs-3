From: "zgraggen" <zgraggen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] nix-prefetch-git: create parent directories
Date: Sat, 23 Apr 2016 00:07:00 +0000
Message-ID: <14909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14909
X-GitHub-Login: zgraggen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Creating nested folders doesn't work with the current `mkdir` command. Adding the `-p` option to create parent directories.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/14909
base-commit: 23f3d86a3be8188a7623fe74727e8c842d01e633
