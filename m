From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.amazon-ion: 0.15.0 -> 0.16.1
Date: Sun, 27 Dec 2026 23:42:35 +0000
Message-ID: <608273.patch.f54c2dc38b85@nixpkgs.nixlore.dev>
In-Reply-To: <608273@nixpkgs.nixlore.dev>
References: <608273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608273/commits/f54c2dc38b85a2ec4080df34d96d5df79560e68d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/amazon-ion/ion-python/compare/v0.15.0...v0.16.1

Changelog: https://github.com/amazon-ion/ion-python/releases/tag/v0.16.1
---
 pkgs/development/python-modules/amazon-ion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/amazon-ion/default.nix b/pkgs/development/python-modules/amazon-ion/default.nix
index 5e94cac249f2..545ce6a45628 100644
--- a/pkgs/development/python-modules/amazon-ion/default.nix
+++ b/pkgs/development/python-modules/amazon-ion/default.nix
@@ -18,7 +18,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "amazon-ion";
-  version = "0.15.0";
+  version = "0.16.1";
   pyproject = true;
 
   src = fetchFromGitHub {
@@ -38,7 +38,7 @@ buildPythonPackage (finalAttrs: {
       + ''
         find "$out" -name .git -exec rm -rf '{}' '+'
       '';
-    hash = "sha256-oAGFD3yKpym+qTehKDlXZAniCoxwIjPvl4QJby7vA6w=";
+    hash = "sha256-X/k9RYaeoOzt6h6fYSd36pBHLRYveAvi2LdxEDwIxxU=";
   };
 
   patches = [
