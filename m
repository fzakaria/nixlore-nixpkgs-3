From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 72/73] python3Packages.pyportainer: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:56 +0000
Message-ID: <608646.patch.498e7438b1bc@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/498e7438b1bc3102f6cfae062731c6539d534be5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyportainer/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyportainer/default.nix b/pkgs/development/python-modules/pyportainer/default.nix
index b16e26e711e9..5f1f79113777 100644
--- a/pkgs/development/python-modules/pyportainer/default.nix
+++ b/pkgs/development/python-modules/pyportainer/default.nix
@@ -10,7 +10,7 @@
   orjson,
   pyprojectVersionPatchHook,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   tenacity,
   yarl,
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
     aresponses
     freezegun
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
