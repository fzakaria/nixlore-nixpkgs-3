From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] cudatext: 1.242.1.5 -> 1.242.3.1
Date: Sat, 02 Jan 2027 11:09:47 +0000
Message-ID: <610513.patch.6fc3de013cd2@nixpkgs.nixlore.dev>
In-Reply-To: <610513@nixpkgs.nixlore.dev>
References: <610513@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610513/commits/6fc3de013cd2e83e98afd277f1d7658026126d65
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cu/cudatext/deps.json   | 12 ++++++------
 pkgs/by-name/cu/cudatext/package.nix |  4 ++--
 2 files changed, 8 insertions(+), 8 deletions(-)

diff --git a/pkgs/by-name/cu/cudatext/deps.json b/pkgs/by-name/cu/cudatext/deps.json
index 454e53bef8be..ddb67badee73 100644
--- a/pkgs/by-name/cu/cudatext/deps.json
+++ b/pkgs/by-name/cu/cudatext/deps.json
@@ -16,8 +16,8 @@
   },
   "ATSynEdit": {
     "owner": "Alexey-T",
-    "rev": "2026.12.16.1",
-    "hash": "sha256-Vo+usmxnrItDhlZRH5ylD07VGC5wPyuXURYN7Lt3dhs="
+    "rev": "2026.12.27",
+    "hash": "sha256-6SzsRHmdcV9AqTIAYhTW8hTDWGhkCi9lScv3549bENo="
   },
   "ATSynEdit_Cmp": {
     "owner": "Alexey-T",
@@ -26,13 +26,13 @@
   },
   "EControl": {
     "owner": "Alexey-T",
-    "rev": "2026.12.15.2",
-    "hash": "sha256-T/3aJihuJfXZb6momlj5VDuGMJ7fg1d17H64auibQ28="
+    "rev": "2026.12.27",
+    "hash": "sha256-RaVmyILO6/gvhbs/xbhvw11V9FGkv+hzSbZBY99UtIU="
   },
   "ATSynEdit_Ex": {
     "owner": "Alexey-T",
-    "rev": "2026.12.16.1",
-    "hash": "sha256-wTTTarVqgG8m1reiOWioLe1UZJDf7OZGX7AW+W7bp7I="
+    "rev": "2026.12.27",
+    "hash": "sha256-VkwAwXuvlNUJlYREQBokMCfeId5hAbRpQycLUP9tRmE="
   },
   "Python-for-Lazarus": {
     "owner": "Alexey-T",
diff --git a/pkgs/by-name/cu/cudatext/package.nix b/pkgs/by-name/cu/cudatext/package.nix
index 9f19ec36cabe..22289cc36e91 100644
--- a/pkgs/by-name/cu/cudatext/package.nix
+++ b/pkgs/by-name/cu/cudatext/package.nix
@@ -43,13 +43,13 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "cudatext";
-  version = "1.242.1.5";
+  version = "1.242.3.1";
 
   src = fetchFromGitHub {
     owner = "Alexey-T";
     repo = "CudaText";
     tag = finalAttrs.version;
-    hash = "sha256-kkCC3iT7rxzomsNi50yX49LtcTJ1sFi9EbonfiQtVd0=";
+    hash = "sha256-WuqMmt/lkIKRsiA37oEKXAMTAntn5VtaN9YLGdQ3Hj0=";
   };
 
   patches = [
