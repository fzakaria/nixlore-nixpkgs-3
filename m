From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 55/66] python3Packages.aiopurpleair: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:39 +0000
Message-ID: <608646.patch.5d0e3589d47f@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/5d0e3589d47f8ff7f91dced72fc09331d7a3cc47
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201539.Qorya7Hsf-X8LzcB9DrBLhTLyKvVkCe1MSxwLirvtl0@z>

---
 pkgs/development/python-modules/aiopurpleair/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiopurpleair/default.nix b/pkgs/development/python-modules/aiopurpleair/default.nix
index 7a0d045a9633..0ed24aa7e089 100644
--- a/pkgs/development/python-modules/aiopurpleair/default.nix
+++ b/pkgs/development/python-modules/aiopurpleair/default.nix
@@ -9,7 +9,7 @@
   pydantic,
   pytest-aiohttp,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
 }:
 
 buildPythonPackage rec {
@@ -38,7 +38,7 @@ buildPythonPackage rec {
     aresponses
     pytest-aiohttp
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTestPaths = [
