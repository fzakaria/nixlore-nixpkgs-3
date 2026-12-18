From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: 2.38.0 -> 2.41.3
Date: Fri, 18 Dec 2026 11:07:56 +0000
Message-ID: <604157.patch.acfcec0ff7e5@nixpkgs.nixlore.dev>
In-Reply-To: <604157@nixpkgs.nixlore.dev>
References: <604157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604157/commits/acfcec0ff7e5cab9409feb90bf06c7e5f18bb52b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-hub/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index b699fbf6fb4b..611e7b4e28ab 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -45,21 +45,21 @@ let
   sources = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-fkq2mx5QdPr0OOxmkWvFoezjQFRH/h04FbIOve5P4Hs=";
+      hash = "sha256-+AeRJYS1Sz8HV8mybjBb0zjNPHHuKfNBReMkQa4LLN0=";
     };
     aarch64-linux = {
       platform = "linux-arm";
-      hash = "sha256-1uGUuN0jeQP0T1chIZNZ1ate9VdnecbdkDhpqn2bqfY=";
+      hash = "sha256-/B8nEBSfzh9Sw8amBBdVOdcSVLCIl20v+3CLhYktkrE=";
     };
     aarch64-darwin = {
       platform = "darwin-arm";
-      hash = "sha256-NuLZUsumgMOS9UxpSFIC69JTNsjnqG6eYkZ8xkVhHAc=";
+      hash = "sha256-PSm+xxyy5/plhs4WUYf1HSE+DvYBE51P+mbLC6vwMko=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "antigravity-hub";
-  version = "2.38.0";
+  version = "2.41.3";
 
   src =
     let
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
-    buildId = "4725664708952064";
+    buildId = "4519145484713984";
     updateScript = ./update.sh;
   };
 
