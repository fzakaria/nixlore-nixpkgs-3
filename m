From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/63] python3Packages.pydaikin: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:27 +0000
Message-ID: <608646.patch.95e141f283b2@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/95e141f283b21a8075dc829ba705eceef0ebf8c0
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201527.xsDMPNaQdr6UCgajBEMtfnDGHIwpkW7DBI_A7iu6Gqc@z>

---
 pkgs/development/python-modules/pydaikin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pydaikin/default.nix b/pkgs/development/python-modules/pydaikin/default.nix
index d65d1bfd1ba8..bfbdd980b8a7 100644
--- a/pkgs/development/python-modules/pydaikin/default.nix
+++ b/pkgs/development/python-modules/pydaikin/default.nix
@@ -7,7 +7,7 @@
   freezegun,
   psutil,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   urllib3,
   setuptools,
   tenacity,
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
     aresponses
     freezegun
     pytest-asyncio
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTests = [
