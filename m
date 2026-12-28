From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 29/73] python3Packages.odp-amsterdam: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:13 +0000
Message-ID: <608646.patch.0c0604b640b2@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/0c0604b640b2ec163f0661117e505924cc6162e7
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/odp-amsterdam/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/odp-amsterdam/default.nix b/pkgs/development/python-modules/odp-amsterdam/default.nix
index aa561d438e9f..6ecfcd3f2901 100644
--- a/pkgs/development/python-modules/odp-amsterdam/default.nix
+++ b/pkgs/development/python-modules/odp-amsterdam/default.nix
@@ -7,7 +7,7 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   uv-build,
   yarl,
@@ -43,7 +43,7 @@ buildPythonPackage (finalAttrs: {
     aresponses
     pytest-asyncio
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
