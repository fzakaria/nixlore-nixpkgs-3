From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/7] elmPackages: move tools to central nodePackages
Date: Mon, 04 May 2020 13:44:10 +0000
Message-ID: <86776.patch.d0d7a20ee0c7@nixpkgs.nixlore.dev>
In-Reply-To: <86776@nixpkgs.nixlore.dev>
References: <86776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86776/commits/d0d7a20ee0c745b2312047d47e93677fcac9236a
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |    22 +-
 .../elm/packages/generate-node-packages.sh    |    13 -
 .../elm/packages/node-composition.nix         |    17 -
 .../compilers/elm/packages/node-packages.json |    12 -
 .../compilers/elm/packages/node-packages.nix  | 14995 ----------------
 5 files changed, 8 insertions(+), 15051 deletions(-)
 delete mode 100755 pkgs/development/compilers/elm/packages/generate-node-packages.sh
 delete mode 100644 pkgs/development/compilers/elm/packages/node-composition.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/node-packages.json
 delete mode 100644 pkgs/development/compilers/elm/packages/node-packages.nix

[nixlore: this patch is 563770 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
diff --git a/pkgs/development/compilers/elm/packages/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/generate-node-packages.sh
diff --git a/pkgs/development/compilers/elm/packages/node-composition.nix b/pkgs/development/compilers/elm/packages/node-composition.nix
diff --git a/pkgs/development/compilers/elm/packages/node-packages.json b/pkgs/development/compilers/elm/packages/node-packages.json
diff --git a/pkgs/development/compilers/elm/packages/node-packages.nix b/pkgs/development/compilers/elm/packages/node-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/d0d7a20ee0c745b2312047d47e93677fcac9236a.patch
