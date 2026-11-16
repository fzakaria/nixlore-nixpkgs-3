From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tree-sitter: 0.27.1 -> 0.27.3
Date: Mon, 16 Nov 2026 13:56:53 +0000
Message-ID: <589033.patch.93fb358061ca@nixpkgs.nixlore.dev>
In-Reply-To: <589033@nixpkgs.nixlore.dev>
References: <589033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/589033/commits/93fb358061ca4cf21b35e63fc432e8a5c0162e41
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tr/tree-sitter/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tr/tree-sitter/package.nix b/pkgs/by-name/tr/tree-sitter/package.nix
index 9f37aec7c971..1cfc8006584e 100644
--- a/pkgs/by-name/tr/tree-sitter/package.nix
+++ b/pkgs/by-name/tr/tree-sitter/package.nix
@@ -152,7 +152,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tree-sitter";
-  version = "0.27.1";
+  version = "0.27.3";
 
   __structuredAttrs = true;
 
@@ -160,11 +160,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "tree-sitter";
     repo = "tree-sitter";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KbPqA6pfplWRUtwRgbNXUF7aivj/n4shJqWbjNO93nQ=";
+    hash = "sha256-mHOBEzH6B20WCU5ITHxCZdM7vAPJJGhjBO/jxSmXx94=";
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-GbW/qFq8X0UNi9LIepTIAKSAqCXM/gdy6XV6s5YO8r0=";
+  cargoHash = "sha256-BAfdGkCv0CqgUNF0HYPncInJ0ZbOC3cg/MJE8Lwrh2A=";
 
   cargoBuildFeatures = lib.optionals wasmSupport [ "wasm" ];
 
