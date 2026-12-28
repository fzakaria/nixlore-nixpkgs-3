From: "Giacomo Di Clerico" <giacomodiclerico@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/6] python3Packages.angr-data: 0.3.0 -> 0.4.1
Date: Mon, 28 Dec 2026 11:41:43 +0000
Message-ID: <608430.patch.66d96aaf29c7@nixpkgs.nixlore.dev>
In-Reply-To: <608430@nixpkgs.nixlore.dev>
References: <608430@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608430/commits/66d96aaf29c74947bff4972d55dd258aa67b679d
X-GitHub-Login: MishowHD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/angr/angr-data/compare/v0.3.0...v0.4.1
Changelog: https://github.com/angr/angr-data/releases/tag/v0.4.1
---
 pkgs/development/python-modules/angr-data/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/angr-data/default.nix b/pkgs/development/python-modules/angr-data/default.nix
index 1e5588146d9c..7fbd32be1c2a 100644
--- a/pkgs/development/python-modules/angr-data/default.nix
+++ b/pkgs/development/python-modules/angr-data/default.nix
@@ -8,7 +8,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "angr-data";
-  version = "0.3.0";
+  version = "0.4.1";
   pyproject = true;
 
   disabled = pythonOlder "3.12";
@@ -17,7 +17,7 @@ buildPythonPackage (finalAttrs: {
     owner = "angr";
     repo = "angr-data";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Y1NZa/M/oZZh6m2CwBq9NGxPE7p4HZuqqaH9fm9ywJo=";
+    hash = "sha256-gBG9AQU81lz0ZQtZcZYdovbimUrNTSYiYGCMvh0HzWA=";
   };
 
   build-system = [ setuptools ];
@@ -32,6 +32,7 @@ buildPythonPackage (finalAttrs: {
     maintainers = with lib.maintainers; [
       connornelson
       fab
+      MishowHD
     ];
   };
 })
