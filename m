From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: 2.38.0 -> 2.41.1
Date: Mon, 14 Dec 2026 16:18:03 +0000
Message-ID: <602374.patch.49b4c7d2c7f4@nixpkgs.nixlore.dev>
In-Reply-To: <602374@nixpkgs.nixlore.dev>
References: <602374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602374/commits/49b4c7d2c7f4cd1a7dbfcbad66838d3a7a6a8419
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-hub/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index b699fbf6fb4b..a6724fdcd110 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -45,21 +45,21 @@ let
   sources = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-fkq2mx5QdPr0OOxmkWvFoezjQFRH/h04FbIOve5P4Hs=";
+      hash = "sha256-2bpA/8ZzPGzhnOUuPcuSw1RQWowg8dp1OLENZZHKKDk=";
     };
     aarch64-linux = {
       platform = "linux-arm";
-      hash = "sha256-1uGUuN0jeQP0T1chIZNZ1ate9VdnecbdkDhpqn2bqfY=";
+      hash = "sha256-/n3aXiVqsyPEtXrvwOai3kYu/zdnbV74BCKK+4KJzgM=";
     };
     aarch64-darwin = {
       platform = "darwin-arm";
-      hash = "sha256-NuLZUsumgMOS9UxpSFIC69JTNsjnqG6eYkZ8xkVhHAc=";
+      hash = "sha256-Xa1v/7bc5A9Iya4pjlZbl35bjGAa+cvr8fZpnusVIgU=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "antigravity-hub";
-  version = "2.38.0";
+  version = "2.41.1";
 
   src =
     let
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
-    buildId = "4725664708952064";
+    buildId = "6030960702128128";
     updateScript = ./update.sh;
   };
 
