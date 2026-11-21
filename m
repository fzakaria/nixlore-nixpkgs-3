From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] kingfisher: 2.22.0 -> 2.23.0
Date: Sat, 21 Nov 2026 12:31:23 +0000
Message-ID: <591265.patch.c40402d65bea@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/c40402d65beab26b908a427f823de03c21601b61
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kingfisher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kingfisher/package.nix b/pkgs/by-name/ki/kingfisher/package.nix
index a4b9d6a3232a..8e47ef10b759 100644
--- a/pkgs/by-name/ki/kingfisher/package.nix
+++ b/pkgs/by-name/ki/kingfisher/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kingfisher";
-  version = "2.22.0";
+  version = "2.23.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mongodb";
     repo = "kingfisher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-F4M/6CyOJBz5FIuYDEDVryE8nkgrxWpFbwPYG7rNrQs=";
+    hash = "sha256-ZqdVe5V4kMVKl+ndSCt4pBSadAzbBLZvqtBSbW5y/dY=";
   };
 
-  cargoHash = "sha256-gZfOaZrBuVsyu7YaSxdbn2VrgEPQBbgCGAqcU7POgAQ=";
+  cargoHash = "sha256-zL4mUumnDQCnktEqJwGHGkD/yNgpmT57Uus+vhOPe5Y=";
 
   nativeBuildInputs = [
     cmake
