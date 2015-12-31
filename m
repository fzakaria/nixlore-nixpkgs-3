From: "exi" <exi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] murmur_git: fix failing build because of changed ice file paths
Date: Thu, 31 Dec 2015 19:02:20 +0000
Message-ID: <12052@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12052
X-GitHub-Login: exi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

build currently fails: https://hydra.nixos.org/build/29216753

This fixes it because upstream moved the path to the ice files.

---
GitHub: https://github.com/NixOS/nixpkgs/pull/12052
base-commit: 0c7db6c696ecd771acafa2ac0ee5840b86a0056a
