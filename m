From: "Timothy DeHerrera" <tim.deh@pm.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elm-language-server: init at 1.3.2
Date: Sun, 01 Sep 2019 04:21:12 +0000
Message-ID: <67866.patch.f8d4ebc9f159@nixpkgs.nixlore.dev>
In-Reply-To: <67866@nixpkgs.nixlore.dev>
References: <67866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/67866/commits/f8d4ebc9f159076ce8d44906d681ed6faa484502
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../node-packages/composition-v10.nix         |    2 +-
 .../node-packages/composition-v12.nix         |    4 +-
 pkgs/development/node-packages/node-env.nix   |  152 +-
 .../node-packages/node-packages-v10.json      |    3 +-
 .../node-packages/node-packages-v10.nix       | 5385 ++++++++++-------
 .../node-packages/node-packages-v12.nix       |   88 +-
 6 files changed, 3371 insertions(+), 2263 deletions(-)

[nixlore: this patch is 511507 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/node-packages/composition-v10.nix b/pkgs/development/node-packages/composition-v10.nix
diff --git a/pkgs/development/node-packages/composition-v12.nix b/pkgs/development/node-packages/composition-v12.nix
diff --git a/pkgs/development/node-packages/node-env.nix b/pkgs/development/node-packages/node-env.nix
diff --git a/pkgs/development/node-packages/node-packages-v10.json b/pkgs/development/node-packages/node-packages-v10.json
diff --git a/pkgs/development/node-packages/node-packages-v10.nix b/pkgs/development/node-packages/node-packages-v10.nix
diff --git a/pkgs/development/node-packages/node-packages-v12.nix b/pkgs/development/node-packages/node-packages-v12.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/f8d4ebc9f159076ce8d44906d681ed6faa484502.patch
