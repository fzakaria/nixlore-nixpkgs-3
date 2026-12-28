From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 67/74] python3Packages.pyzonneplan: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:51 +0000
Message-ID: <608646.patch.a851d4f05c5c@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/a851d4f05c5cb41edde83dc73a2263517c503283
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyzonneplan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyzonneplan/default.nix b/pkgs/development/python-modules/pyzonneplan/default.nix
index 0b59645bb963..acd312c14efc 100644
--- a/pkgs/development/python-modules/pyzonneplan/default.nix
+++ b/pkgs/development/python-modules/pyzonneplan/default.nix
@@ -11,7 +11,7 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   tenacity,
   yarl,
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     freezegun
     pytest-asyncio
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
