From: =?utf-8?q?J=C3=B6rg_Thalheim?= <joerg@thalheim.io>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nodePackages_4_x: remove in favor of nodePackages_6_x
Date: Tue, 18 Apr 2017 20:28:30 +0000
Message-ID: <25006.patch.e7add952b668@nixpkgs.nixlore.dev>
In-Reply-To: <25006@nixpkgs.nixlore.dev>
References: <25006@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/25006/commits/e7add952b66839e4032619892d0e64f1278523c6
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../mobile/titaniumenv/default.nix            |    10 +-
 .../node-packages/composition-v4.nix          |    16 -
 pkgs/development/node-packages/default-v4.nix |    50 -
 pkgs/development/node-packages/generate.sh    |     1 -
 .../node-packages/node-packages-v4.nix        | 41973 ----------------
 pkgs/top-level/all-packages.nix               |     8 +-
 6 files changed, 8 insertions(+), 42050 deletions(-)
 delete mode 100644 pkgs/development/node-packages/composition-v4.nix
 delete mode 100644 pkgs/development/node-packages/default-v4.nix
 delete mode 100644 pkgs/development/node-packages/node-packages-v4.nix

[nixlore: this patch is 1446003 bytes, so its hunks are left out. The file headers below are complete.]

diff --git a/pkgs/development/mobile/titaniumenv/default.nix b/pkgs/development/mobile/titaniumenv/default.nix
diff --git a/pkgs/development/node-packages/composition-v4.nix b/pkgs/development/node-packages/composition-v4.nix
diff --git a/pkgs/development/node-packages/default-v4.nix b/pkgs/development/node-packages/default-v4.nix
diff --git a/pkgs/development/node-packages/generate.sh b/pkgs/development/node-packages/generate.sh
diff --git a/pkgs/development/node-packages/node-packages-v4.nix b/pkgs/development/node-packages/node-packages-v4.nix
diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix

The whole patch: https://github.com/NixOS/nixpkgs/commit/e7add952b66839e4032619892d0e64f1278523c6.patch
