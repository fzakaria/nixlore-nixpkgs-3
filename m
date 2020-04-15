From: "Marek Fajkus" <marek.faj@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] elmPackages: Refactor lib and builds of packages
Date: Wed, 15 Apr 2020 19:40:35 +0000
Message-ID: <85324.patch.b9e9effb442f@nixpkgs.nixlore.dev>
In-Reply-To: <85324@nixpkgs.nixlore.dev>
References: <85324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85324/commits/b9e9effb442f5a937804399f803157498bcabf55
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/elm/default.nix    |   58 +-
 .../elm/packages/generate-node-packages.sh    |    2 +-
 .../compilers/elm/packages/lib.nix            |   43 +
 .../elm/packages/node-composition.nix         |    2 +-
 .../compilers/elm/packages/node-packages.nix  | 5050 ++++++++---------
 .../compilers/elm/packages/patch-binwrap.nix  |   30 -
 6 files changed, 2444 insertions(+), 2741 deletions(-)
 create mode 100644 pkgs/development/compilers/elm/packages/lib.nix
 delete mode 100644 pkgs/development/compilers/elm/packages/patch-binwrap.nix

[nixlore: this patch is 568775 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/compilers/elm/default.nix b/pkgs/development/compilers/elm/default.nix
diff --git a/pkgs/development/compilers/elm/packages/generate-node-packages.sh b/pkgs/development/compilers/elm/packages/generate-node-packages.sh
diff --git a/pkgs/development/compilers/elm/packages/lib.nix b/pkgs/development/compilers/elm/packages/lib.nix
diff --git a/pkgs/development/compilers/elm/packages/node-composition.nix b/pkgs/development/compilers/elm/packages/node-composition.nix
diff --git a/pkgs/development/compilers/elm/packages/node-packages.nix b/pkgs/development/compilers/elm/packages/node-packages.nix
diff --git a/pkgs/development/compilers/elm/packages/patch-binwrap.nix b/pkgs/development/compilers/elm/packages/patch-binwrap.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/b9e9effb442f5a937804399f803157498bcabf55.patch
