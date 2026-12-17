From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] pyxel: 3.0.6 -> 3.0.8
Date: Thu, 17 Dec 2026 23:33:25 +0000
Message-ID: <603997.patch.ca0b8a41f8fd@nixpkgs.nixlore.dev>
In-Reply-To: <603997@nixpkgs.nixlore.dev>
References: <603997@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603997/commits/ca0b8a41f8fd8ab022363ab4d19cc0c847f6ce4b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/py/pyxel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/py/pyxel/package.nix b/pkgs/by-name/py/pyxel/package.nix
index e7aa3b6d0783..592fa88b5c1e 100644
--- a/pkgs/by-name/py/pyxel/package.nix
+++ b/pkgs/by-name/py/pyxel/package.nix
@@ -11,14 +11,14 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "pyxel";
-  version = "3.0.6";
+  version = "3.0.8";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "kitao";
     repo = "pyxel";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-WWbaJHTdD8OccZ9UmLydxMOEdtN982E7E20YratsM20=";
+    hash = "sha256-jwWY6jrbRHj0gb8Ydbjedewyv0d5OV3+ufmUIGxj8bA=";
   };
 
   cargoRoot = "crates";
@@ -30,7 +30,7 @@ python3Packages.buildPythonApplication (finalAttrs: {
       version
       cargoRoot
       ;
-    hash = "sha256-rLDhAdTuQcM1qK7bPAOVCswDaxsYNSAsh7191eU5wXY=";
+    hash = "sha256-19V3k686VzYV4UAFzVzbuJWpGDjNFNR1XntrV/6k0eI=";
   };
 
   buildAndTestSubdir = "python";
