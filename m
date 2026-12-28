From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 52/59] python3Packages.aiomelcloudhome: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:36 +0000
Message-ID: <608646.patch.82c7b494f77f@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/82c7b494f77f06d469cb8b564855b182d2f546f8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201536.DxqmtyBysc2YYT1-QyIUMZaYCbCL8kffxxwPufigz5o@z>

---
 pkgs/development/python-modules/aiomelcloudhome/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aiomelcloudhome/default.nix b/pkgs/development/python-modules/aiomelcloudhome/default.nix
index 85bafcc481e7..bb74342adc77 100644
--- a/pkgs/development/python-modules/aiomelcloudhome/default.nix
+++ b/pkgs/development/python-modules/aiomelcloudhome/default.nix
@@ -8,7 +8,7 @@
   pydantic,
   pyprojectVersionPatchHook,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   tenacity,
   yarl,
@@ -40,7 +40,7 @@ buildPythonPackage (finalAttrs: {
   nativeCheckInputs = [
     aresponses
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
