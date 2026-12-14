From: "cleboost" <clement.balarot@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] antigravity-hub: 2.38.0 -> 2.40.0
Date: Mon, 14 Dec 2026 16:18:03 +0000
Message-ID: <602374.patch.cf321ba69def@nixpkgs.nixlore.dev>
In-Reply-To: <602374@nixpkgs.nixlore.dev>
References: <602374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602374/commits/cf321ba69defcc1cf7cf1e47acb2310f8b1151da
X-GitHub-Login: Cleboost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/an/antigravity-hub/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/an/antigravity-hub/package.nix b/pkgs/by-name/an/antigravity-hub/package.nix
index b699fbf6fb4b..7e1ec659f135 100644
--- a/pkgs/by-name/an/antigravity-hub/package.nix
+++ b/pkgs/by-name/an/antigravity-hub/package.nix
@@ -45,21 +45,21 @@ let
   sources = {
     x86_64-linux = {
       platform = "linux-x64";
-      hash = "sha256-fkq2mx5QdPr0OOxmkWvFoezjQFRH/h04FbIOve5P4Hs=";
+      hash = "sha256-iCzApTnHA6fFaK99V5dctm5Jd98ZhDqQsAWIKf62hmo=";
     };
     aarch64-linux = {
       platform = "linux-arm";
-      hash = "sha256-1uGUuN0jeQP0T1chIZNZ1ate9VdnecbdkDhpqn2bqfY=";
+      hash = "sha256-7WoJQaGTuSJ8QKm4lfM5PsCMRYiCYu0c1asGN322QFQ=";
     };
     aarch64-darwin = {
       platform = "darwin-arm";
-      hash = "sha256-NuLZUsumgMOS9UxpSFIC69JTNsjnqG6eYkZ8xkVhHAc=";
+      hash = "sha256-3BCTMn8dFLkAbiZ4DZe7Gnu70b864LCdwJjb5XpJn48=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "antigravity-hub";
-  version = "2.38.0";
+  version = "2.40.0";
 
   src =
     let
@@ -183,7 +183,7 @@ stdenv.mkDerivation (finalAttrs: {
 
   passthru = {
     # Download URLs embed a build ID next to the version, e.g. `2.12.2-6298742303883264`.
-    buildId = "4725664708952064";
+    buildId = "5902526466359296";
     updateScript = ./update.sh;
   };
 
