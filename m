From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/73] python3Packages.aiomodernforms: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:17 +0000
Message-ID: <608646.patch.fba0225a15bf@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/fba0225a15bf3cffc4bb2f61abd22678bca55665
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiomodernforms/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomodernforms/default.nix b/pkgs/development/python-modules/aiomodernforms/default.nix
index d9d016c8cbed..c0da58dc0313 100644
--- a/pkgs/development/python-modules/aiomodernforms/default.nix
+++ b/pkgs/development/python-modules/aiomodernforms/default.nix
@@ -8,7 +8,7 @@
   yarl,
   aresponses,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage (finalAttrs: {
@@ -34,7 +34,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aresponses
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   __darwinAllowLocalNetworking = true;
