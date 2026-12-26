From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nanosvg-fltk: 2022-12-22 -> 2023-12-02
Date: Sat, 26 Dec 2026 13:52:16 +0000
Message-ID: <607645.patch.d2c1e9fadfcc@nixpkgs.nixlore.dev>
In-Reply-To: <607645@nixpkgs.nixlore.dev>
References: <607645@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607645/commits/d2c1e9fadfcc395f2dc621393b9a4756c22ebaa1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/na/nanosvg-fltk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/na/nanosvg-fltk/package.nix b/pkgs/by-name/na/nanosvg-fltk/package.nix
index 7950a1d599ca..86078b21f585 100644
--- a/pkgs/by-name/na/nanosvg-fltk/package.nix
+++ b/pkgs/by-name/na/nanosvg-fltk/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "nanosvg-fltk";
-  version = "2022-12-22";
+  version = "2023-12-02";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -16,7 +16,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "fltk";
     repo = "nanosvg";
     tag = "fltk_${finalAttrs.version}";
-    hash = "sha256-WNdAYu66ggpSYJ8Kt57yEA4mSTv+Rvzj9Rm1q765HpY=";
+    hash = "sha256-3Nn2rrJBPSwLCX9TAFXKsctQ0AvOzOSPtJ2sa/7sdLo=";
   };
 
   nativeBuildInputs = [ cmake ];
