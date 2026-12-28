From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 59/66] python3Packages.aioseafile: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:43 +0000
Message-ID: <608646.patch.1dff9b8aafbd@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/1dff9b8aafbd96df32b2f0bb9c74758e77b66885
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201543.gPtSjB4ZDmqhWiJHV7SV4Jt8M7O6oKgYXLEWERomrhM@z>

---
 pkgs/development/python-modules/aioseafile/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioseafile/default.nix b/pkgs/development/python-modules/aioseafile/default.nix
index e633bb540de0..1316e763f7e1 100644
--- a/pkgs/development/python-modules/aioseafile/default.nix
+++ b/pkgs/development/python-modules/aioseafile/default.nix
@@ -10,7 +10,7 @@
   pyprojectVersionPatchHook,
   pytest-asyncio_0,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pythonOlder,
   syrupy,
   tenacity,
@@ -47,7 +47,7 @@ buildPythonPackage (finalAttrs: {
     aresponses
     pytest-asyncio_0
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
