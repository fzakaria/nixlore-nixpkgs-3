From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/63] python3Packages.devolo-plc-api: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:28 +0000
Message-ID: <608646.patch.7ccb36d91441@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/7ccb36d91441e3533a0a8bc5a229a40bda7be406
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201528.YBFc0JF5ucrdcDNatzqVKFWBuBnTcxzhiA36CvSaeUc@z>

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
 
