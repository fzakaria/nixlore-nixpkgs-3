From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 64/73] python3Packages.simplisafe-python: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:48 +0000
Message-ID: <608646.patch.9077239600ca@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/9077239600cac68a1263b0f4fa64aec8a6276da8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/simplisafe-python/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/simplisafe-python/default.nix b/pkgs/development/python-modules/simplisafe-python/default.nix
index 6895fe229f9e..38c5166bebb2 100644
--- a/pkgs/development/python-modules/simplisafe-python/default.nix
+++ b/pkgs/development/python-modules/simplisafe-python/default.nix
@@ -11,7 +11,7 @@
   poetry-core,
   pytest-aiohttp,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytz,
   types-pytz,
   voluptuous,
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
     aresponses
     pytest-aiohttp
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
     types-pytz
   ];
 
