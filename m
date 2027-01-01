From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] tuicr: 0.31.0 -> 0.32.0
Date: Fri, 01 Jan 2027 23:23:11 +0000
Message-ID: <610352.patch.7a48c9229a16@nixpkgs.nixlore.dev>
In-Reply-To: <610352@nixpkgs.nixlore.dev>
References: <610352@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610352/commits/7a48c9229a16763eb6079254f0665177cbb2c166
X-GitHub-Login: init0-lux
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/agavra/tuicr/compare/v0.31.0...v0.32.0

Changelog: https://github.com/agavra/tuicr/blob/v0.32.0/CHANGELOG.md
---
 pkgs/by-name/tu/tuicr/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tuicr/package.nix b/pkgs/by-name/tu/tuicr/package.nix
index 017e6c7da56f..d7d9fd20c57c 100644
--- a/pkgs/by-name/tu/tuicr/package.nix
+++ b/pkgs/by-name/tu/tuicr/package.nix
@@ -14,7 +14,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tuicr";
-  version = "0.31.0";
+  version = "0.32.0";
 
   __structuredAttrs = true;
 
@@ -22,10 +22,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "agavra";
     repo = "tuicr";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-zz5Zk9anj0OcHkb/HDcBR6kn2HtJxanz5iksJiRRke4=";
+    hash = "sha256-up8H4YDc+IDfdeSHzu+shz/TopuWBNGd3aAtrjj/VJc=";
   };
 
-  cargoHash = "sha256-iX3Tx+/HgkuVNfvs0jLLDw1SI7nNTyKhF8v2uRqocD4=";
+  cargoHash = "sha256-9jWTp8sU3U6W3jpDLnx+ExtRu+htmZ7TFFAyybT4aU0=";
 
   buildInputs = [
     aws-lc
