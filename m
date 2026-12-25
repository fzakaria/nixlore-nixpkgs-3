From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] ameba-ls: 0.2.0 -> 0.2.1
Date: Fri, 25 Dec 2026 10:42:29 +0000
Message-ID: <607180.patch.d1732f6314d2@nixpkgs.nixlore.dev>
In-Reply-To: <607180@nixpkgs.nixlore.dev>
References: <607180@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607180/commits/d1732f6314d2c6ba0a7915fb215b12151588a8c4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/am/ameba-ls/package.nix |  4 ++--
 pkgs/by-name/am/ameba-ls/shards.nix  | 13 ++++---------
 2 files changed, 6 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/am/ameba-ls/package.nix b/pkgs/by-name/am/ameba-ls/package.nix
index 2d8b2412f8c5..4365132486a5 100644
--- a/pkgs/by-name/am/ameba-ls/package.nix
+++ b/pkgs/by-name/am/ameba-ls/package.nix
@@ -12,7 +12,7 @@
 
 crystal.buildCrystalPackage rec {
   pname = "ameba-ls";
-  version = "0.2.0";
+  version = "0.2.1";
 
   __structuredAttrs = true;
 
@@ -20,7 +20,7 @@ crystal.buildCrystalPackage rec {
     owner = "crystal-ameba";
     repo = "ameba-ls";
     tag = "v${version}";
-    hash = "sha256-0HIs+KpsiIDDh9pqg1bDLAcvCV2M7S5TJGtLycNxndI=";
+    hash = "sha256-kRJIm5gPuPpV7U9DMtrrbqkEGhN/gRcu40AgKEYjECM=";
   };
 
   shardsFile = ./shards.nix;
diff --git a/pkgs/by-name/am/ameba-ls/shards.nix b/pkgs/by-name/am/ameba-ls/shards.nix
index ccd81919e01f..c4e4a2b2a0b8 100644
--- a/pkgs/by-name/am/ameba-ls/shards.nix
+++ b/pkgs/by-name/am/ameba-ls/shards.nix
@@ -1,24 +1,19 @@
 {
   "ameba" = {
     url = "https://github.com/crystal-ameba/ameba.git";
-    rev = "v1.7.0";
-    sha256 = "0blfyizcajyrgbfxhiwnvf1xmz3wfx6kpf9jf8x7daxihany4r9z";
+    rev = "v1.7.1";
+    sha256 = "0bh19akb7civajzf715150c2117xp63c30ihfh06pypqsql3ffp0";
   };
   "larimar" = {
     url = "https://github.com/nobodywasishere/larimar.git";
-    rev = "84872f191466e41eb986a905e1559ffb8f160684";
-    sha256 = "0w5l4kx7895hshk3gydn9lrhdvykm8k2whc7j05yqfqk0yx80j6i";
+    rev = "897f385c7b809cd0d1ab1402c220bc47ed3523f3";
+    sha256 = "0qczkpy7iwxq9k9vppqsgq4pgsvj4bqjzcdv6x2b8vfx8p7nzpj1";
   };
   "lsprotocol" = {
     url = "https://github.com/nobodywasishere/lsprotocol-crystal.git";
     rev = "28986890c7657af4aefea8355ca3f3c7fc2bc9dd";
     sha256 = "0pccgq5g87mnvrhpgw3j22p3wgch8kp1svxcrbz2dha7zvgn65kj";
   };
-  "rwlock" = {
-    url = "https://github.com/spider-gazelle/readers-writer.git";
-    rev = "v1.0.7";
-    sha256 = "1cs4ang50cza7sb5zh94rl1ppwcn9z1l8jjcsshhy4w72wkbqyny";
-  };
   "tree_sitter" = {
     url = "https://github.com/crystal-lang-tools/crystal-tree-sitter.git";
     rev = "1d46ca231a641b30b8e7fbbae7eba050f7717a9f";
