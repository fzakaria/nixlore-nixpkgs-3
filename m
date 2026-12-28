From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 44/73] python3Packages.easyenergy: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:28 +0000
Message-ID: <608646.patch.2423089f3bf7@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/2423089f3bf7558dad0228226f38fda653f4bf10
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/easyenergy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/easyenergy/default.nix b/pkgs/development/python-modules/easyenergy/default.nix
index 327fd80ced90..8be4db1069f8 100644
--- a/pkgs/development/python-modules/easyenergy/default.nix
+++ b/pkgs/development/python-modules/easyenergy/default.nix
@@ -11,7 +11,7 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytest-freezer,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   typer,
   yarl,
@@ -56,7 +56,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytest-freezer
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ]
   ++ lib.concatAttrValues optional-dependencies;
