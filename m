From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/73] python3Packages.devolo-plc-api: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:27 +0000
Message-ID: <608646.patch.a31dd64e17c2@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/a31dd64e17c2846c342d2db75c926018157eb104
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/devolo-plc-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/devolo-plc-api/default.nix b/pkgs/development/python-modules/devolo-plc-api/default.nix
index 3e4a8cb2a471..2a71486deecc 100644
--- a/pkgs/development/python-modules/devolo-plc-api/default.nix
+++ b/pkgs/development/python-modules/devolo-plc-api/default.nix
@@ -7,7 +7,7 @@
   pytest-asyncio_0,
   pytest-httpx,
   pytest-mock,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   segno,
   setuptools-scm,
   syrupy,
@@ -48,7 +48,7 @@ buildPythonPackage (finalAttrs: {
     pytest-asyncio_0
     pytest-httpx
     pytest-mock
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
