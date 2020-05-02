From: "pacien" <pacien.trangirard@pacien.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ldgallery: init at 2.0
Date: Sat, 02 May 2020 15:49:44 +0000
Message-ID: <86599.patch.0f005c213275@nixpkgs.nixlore.dev>
In-Reply-To: <86599@nixpkgs.nixlore.dev>
References: <86599@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/86599/commits/0f005c21327575cddea9603ad781f0e0c2dfa962
X-GitHub-Login: pacien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../haskell-modules/non-hackage-packages.nix  |     2 +
 .../graphics/ldgallery/compiler/default.nix   |    37 +
 .../graphics/ldgallery/compiler/generate.sh   |    19 +
 pkgs/tools/graphics/ldgallery/default.nix     |    53 +
 .../graphics/ldgallery/viewer/default.nix     |    53 +
 .../graphics/ldgallery/viewer/generate.sh     |    34 +
 .../ldgallery/viewer/node-composition.nix     |    17 +
 .../ldgallery/viewer/node-packages.nix        | 13269 ++++++++++++++++
 pkgs/top-level/all-packages.nix               |     2 +
 9 files changed, 13486 insertions(+)
 create mode 100644 pkgs/tools/graphics/ldgallery/compiler/default.nix
 create mode 100755 pkgs/tools/graphics/ldgallery/compiler/generate.sh
 create mode 100644 pkgs/tools/graphics/ldgallery/default.nix
 create mode 100644 pkgs/tools/graphics/ldgallery/viewer/default.nix
 create mode 100755 pkgs/tools/graphics/ldgallery/viewer/generate.sh
 create mode 100644 pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
 create mode 100644 pkgs/tools/graphics/ldgallery/viewer/node-packages.nix

[nixlore: this patch is 520143 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/haskell-modules/non-hackage-packages.nix b/pkgs/development/haskell-modules/non-hackage-packages.nix
diff --git a/pkgs/tools/graphics/ldgallery/compiler/default.nix b/pkgs/tools/graphics/ldgallery/compiler/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/compiler/generate.sh b/pkgs/tools/graphics/ldgallery/compiler/generate.sh
diff --git a/pkgs/tools/graphics/ldgallery/default.nix b/pkgs/tools/graphics/ldgallery/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/default.nix b/pkgs/tools/graphics/ldgallery/viewer/default.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/generate.sh b/pkgs/tools/graphics/ldgallery/viewer/generate.sh
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix b/pkgs/tools/graphics/ldgallery/viewer/node-composition.nix
diff --git a/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix b/pkgs/tools/graphics/ldgallery/viewer/node-packages.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/0f005c21327575cddea9603ad781f0e0c2dfa962.patch
