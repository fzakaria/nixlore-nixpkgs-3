From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kingfisher: 2.23.0 -> 2.25.0
Date: Thu, 31 Dec 2026 08:14:17 +0000
Message-ID: <609741.patch.2c0654f0eb58@nixpkgs.nixlore.dev>
In-Reply-To: <609741@nixpkgs.nixlore.dev>
References: <609741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609741/commits/2c0654f0eb583a8fe676c9b06bba49c80ea86cb1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kingfisher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kingfisher/package.nix b/pkgs/by-name/ki/kingfisher/package.nix
index 8e47ef10b759..948ca11f3ff7 100644
--- a/pkgs/by-name/ki/kingfisher/package.nix
+++ b/pkgs/by-name/ki/kingfisher/package.nix
@@ -17,7 +17,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "kingfisher";
-  version = "2.23.0";
+  version = "2.25.0";
 
   __structuredAttrs = true;
 
@@ -25,10 +25,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "mongodb";
     repo = "kingfisher";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZqdVe5V4kMVKl+ndSCt4pBSadAzbBLZvqtBSbW5y/dY=";
+    hash = "sha256-Nw/Z5ApPzIVWi4LVYIOA3M92vhRaUfGLVRnG7K1uT54=";
   };
 
-  cargoHash = "sha256-zL4mUumnDQCnktEqJwGHGkD/yNgpmT57Uus+vhOPe5Y=";
+  cargoHash = "sha256-8/qb5lo8R+2nC/5UHpHnp+rXWp55vbMHvlwBgpl2YDE=";
 
   nativeBuildInputs = [
     cmake
