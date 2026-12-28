From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 39/66] python3Packages.pytile: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:23 +0000
Message-ID: <608646.patch.733d134d9d08@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/733d134d9d08c152be6f6bf5282f3e81e8dadca1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201523.sho-KdCgd5WJLebkt12qzzrmF_0CVj8kAJjajtBub3A@z>

---
 pkgs/development/python-modules/pytile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pytile/default.nix b/pkgs/development/python-modules/pytile/default.nix
index 0e4254a3fb54..b8f24023faff 100644
--- a/pkgs/development/python-modules/pytile/default.nix
+++ b/pkgs/development/python-modules/pytile/default.nix
@@ -8,7 +8,7 @@
   poetry-core,
   pytest-aiohttp,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   yarl,
 }:
 
@@ -36,7 +36,7 @@ buildPythonPackage rec {
     aresponses
     pytest-aiohttp
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTestPaths = [
