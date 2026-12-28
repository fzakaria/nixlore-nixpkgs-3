From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/73] python3Packages.aiowatttime: use pytest 9.1
Date: Mon, 28 Dec 2026 20:14:56 +0000
Message-ID: <608646.patch.971e3c30dbd0@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/971e3c30dbd0fc7da3a11ee3fcab5373f8be1d2f
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aiowatttime/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiowatttime/default.nix b/pkgs/development/python-modules/aiowatttime/default.nix
index fb90effd4af4..8d14ec013dae 100644
--- a/pkgs/development/python-modules/aiowatttime/default.nix
+++ b/pkgs/development/python-modules/aiowatttime/default.nix
@@ -8,7 +8,7 @@
   poetry-core,
   pytest-aiohttp,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   yarl,
 }:
 
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     aresponses
     pytest-aiohttp
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   # Ignore the examples directory as the files are prefixed with test_
