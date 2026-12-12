From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.ocrmypdf: 17.14.2 -> 17.15.1
Date: Sat, 12 Dec 2026 15:20:46 +0000
Message-ID: <601400.patch.8c8c9075cab7@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/8c8c9075cab745d527e804ee1d56b99cbd052827
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212152046.35nxGCwBVpVSVYLV016TIemY5Nxz5C-CIx8fEMfKGZY@z>

Diff: https://github.com/ocrmypdf/OCRmyPDF/compare/v17.14.2...v17.15.1

Changelog: https://github.com/ocrmypdf/OCRmyPDF/blob/v17.15.1/docs/releasenotes/version17.md
---
 pkgs/development/python-modules/ocrmypdf/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/ocrmypdf/default.nix b/pkgs/development/python-modules/ocrmypdf/default.nix
index 13667c627803..bef18ca228d1 100644
--- a/pkgs/development/python-modules/ocrmypdf/default.nix
+++ b/pkgs/development/python-modules/ocrmypdf/default.nix
@@ -39,7 +39,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "ocrmypdf";
-  version = "17.14.2";
+  version = "17.15.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -52,7 +52,7 @@ buildPythonPackage (finalAttrs: {
     postFetch = ''
       rm "$out/.git_archival.txt"
     '';
-    hash = "sha256-5HGkwF98L7TnFP2WjJfowD4BCttMnBhCEjXWInbQwjU=";
+    hash = "sha256-B2S8ZhECLowjdvXo+a/9buuc2kS5Hu1pJi9IWEE+NG4=";
   };
 
   patches = [
