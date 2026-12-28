From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/73] python3Packages.python-bsblan: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:25 +0000
Message-ID: <608646.patch.8f84c72cbe44@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/8f84c72cbe44c88dd91302f1e90e4649a670a1fb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/python-bsblan/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-bsblan/default.nix b/pkgs/development/python-modules/python-bsblan/default.nix
index 505dd0e63345..c9f0720f2d57 100644
--- a/pkgs/development/python-modules/python-bsblan/default.nix
+++ b/pkgs/development/python-modules/python-bsblan/default.nix
@@ -12,7 +12,7 @@
   pytest-cov-stub,
   pytest-mock,
   pytest-xdist,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   yarl,
   zeroconf,
 }:
@@ -52,7 +52,7 @@ buildPythonPackage (finalAttrs: {
     pytest-cov-stub
     pytest-mock
     pytest-xdist
-    pytestCheckHook
+    pytest9_1CheckHook
     zeroconf
   ];
 
