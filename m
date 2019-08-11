From: "Timo Kaufmann" <timokau@zoho.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Revert "LTS Haskell 14.0"
Date: Sun, 11 Aug 2019 21:46:27 +0000
Message-ID: <66493.patch.7a6f960f9adb@nixpkgs.nixlore.dev>
In-Reply-To: <66493@nixpkgs.nixlore.dev>
References: <66493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66493/commits/7a6f960f9adb3faafb13763dc04283f0152d2120
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/configuration-common.nix  |   53 +-
 .../configuration-ghc-8.2.x.nix               |    4 +-
 .../configuration-hackage2nix.yaml            | 1661 ++-
 .../haskell-modules/configuration-nix.nix     |   13 +-
 .../haskell-modules/hackage-packages.nix      | 9187 +++++++++++++----
 .../haskell-modules/patches/clock-0.7.2.patch |   59 +
 pkgs/development/tools/cachix/default.nix     |    6 +
 pkgs/top-level/all-packages.nix               |    2 +-
 8 files changed, 7796 insertions(+), 3189 deletions(-)
 create mode 100644 pkgs/development/haskell-modules/patches/clock-0.7.2.patch
 create mode 100644 pkgs/development/tools/cachix/default.nix

[nixlore: this patch is 821045 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/configuration-common.nix b/pkgs/development/haskell-modules/configuration-common.nix
diff --git a/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix b/pkgs/development/haskell-modules/configuration-ghc-8.2.x.nix
diff --git a/pkgs/development/haskell-modules/configuration-hackage2nix.yaml b/pkgs/development/haskell-modules/configuration-hackage2nix.yaml
diff --git a/pkgs/development/haskell-modules/configuration-nix.nix b/pkgs/development/haskell-modules/configuration-nix.nix
diff --git a/pkgs/development/haskell-modules/hackage-packages.nix b/pkgs/development/haskell-modules/hackage-packages.nix
diff --git a/pkgs/development/haskell-modules/patches/clock-0.7.2.patch b/pkgs/development/haskell-modules/patches/clock-0.7.2.patch
diff --git a/pkgs/development/tools/cachix/default.nix b/pkgs/development/tools/cachix/default.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/7a6f960f9adb3faafb13763dc04283f0152d2120.patch
