From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] vtm: 2026.10.12 -> 2026.12.25
Date: Fri, 25 Dec 2026 16:49:50 +0000
Message-ID: <607294.patch.5fd3721be6fd@nixpkgs.nixlore.dev>
In-Reply-To: <607294@nixpkgs.nixlore.dev>
References: <607294@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607294/commits/5fd3721be6fd1fb15698be314a4cda764316d3cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/vt/vtm/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/vt/vtm/package.nix b/pkgs/by-name/vt/vtm/package.nix
index 6dbf1a27c2f8..2ef2ed0ecf16 100644
--- a/pkgs/by-name/vt/vtm/package.nix
+++ b/pkgs/by-name/vt/vtm/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "vtm";
-  version = "2026.10.12";
+  version = "2026.12.25";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "directvt";
     repo = "vtm";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-5iarTge0IZkO8IuwgtwU+v7CmNJTsJ+/9T6BXRkV3hU=";
+    hash = "sha256-Ej14cqTTj+U1hMbZYQjFH6QmgTagHlmfZDbI29tAIi8=";
   };
 
   nativeBuildInputs = [
