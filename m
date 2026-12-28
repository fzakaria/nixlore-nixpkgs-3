From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 70/73] python3Packages.regenmaschine: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:54 +0000
Message-ID: <608646.patch.8ed26a81e6c0@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/8ed26a81e6c087d26b944eaefcab4b136e685989
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/regenmaschine/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/regenmaschine/default.nix b/pkgs/development/python-modules/regenmaschine/default.nix
index f893229b11a3..3bb620ef2c25 100644
--- a/pkgs/development/python-modules/regenmaschine/default.nix
+++ b/pkgs/development/python-modules/regenmaschine/default.nix
@@ -9,7 +9,7 @@
   pytest-aiohttp,
   pytest-asyncio,
   pytest-mock,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   typing-extensions,
 }:
 
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     pytest-aiohttp
     pytest-asyncio
     pytest-mock
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTestPaths = [
