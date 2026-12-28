From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 28/63] python3Packages.pyairvisual: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:12 +0000
Message-ID: <608646.patch.94b1ab25f59e@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/94b1ab25f59ebfcb843006f57c698e5e1036f061
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201512.AW1f0n5PdokrCkhXoqvF4Sq5YePTf6ZAe8iWvUtPxno@z>

---
 pkgs/development/python-modules/pyairvisual/default.nix | 5 ++---
 1 file changed, 2 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/pyairvisual/default.nix b/pkgs/development/python-modules/pyairvisual/default.nix
index 0ac29b7b40a5..9f3b4e228a2f 100644
--- a/pkgs/development/python-modules/pyairvisual/default.nix
+++ b/pkgs/development/python-modules/pyairvisual/default.nix
@@ -11,7 +11,7 @@
   pysmb,
   pytest-aiohttp,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -43,8 +43,7 @@ buildPythonPackage rec {
     aresponses
     pytest-aiohttp
     pytest-asyncio
-    pytestCheckHook
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTestPaths = [
