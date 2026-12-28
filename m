From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] kilo: 7.10.0 -> 7.11.3
Date: Mon, 28 Dec 2026 07:57:27 +0000
Message-ID: <608381.patch.a21afe93f24a@nixpkgs.nixlore.dev>
In-Reply-To: <608381@nixpkgs.nixlore.dev>
References: <608381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608381/commits/a21afe93f24aecf6aac938cbed69b037714a65b1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ki/kilo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ki/kilo/package.nix b/pkgs/by-name/ki/kilo/package.nix
index 04457ec1bde7..e68fc1e838d7 100644
--- a/pkgs/by-name/ki/kilo/package.nix
+++ b/pkgs/by-name/ki/kilo/package.nix
@@ -17,13 +17,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "kilo";
-  version = "7.10.0";
+  version = "7.11.3";
 
   src = fetchFromGitHub {
     owner = "Kilo-Org";
     repo = "kilocode";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-J9gdlLVWV4N35dSW6mrNK03JZREF+CHfrOg8yj/TQBg=";
+    hash = "sha256-FvdPdQ81XTpwtgju3KANfn1lVFf9pV5mluoonNRzRVs=";
   };
 
   node_modules = stdenvNoCC.mkDerivation {
@@ -75,7 +75,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
 
     outputHash =
       {
-        x86_64-linux = "sha256-8VO8xBLrR+vx1152DFjXY9zVOM1EH+O6AE7xngoyW0I=";
+        x86_64-linux = "sha256-YTp7tkUm+CNJ6Q1lsaGKipu4B8oWDMfLke68/DKR9TY=";
         aarch64-linux = "sha256-cbUqWf07eULVjNpQQHvTh8yImH0Em8ipvirFVLa1GlA=";
         aarch64-darwin = "sha256-9yX8Ozx45EFENgOEdR9bxEsVd/ClS86pHyvSqahNdfg=";
       }
