From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/52] python3Packages.aioskybell: use pytest 9.1
Date: Mon, 28 Dec 2026 20:14:53 +0000
Message-ID: <608646.patch.57b2b2fc5779@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/57b2b2fc57799facbae3ec9e6ef4998fd237eea6
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201453.zNzzpf5MhRhkidR6i0C9gNgOFV_k0VwwZarIkBmWcOY@z>

---
 pkgs/development/python-modules/aioskybell/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aioskybell/default.nix b/pkgs/development/python-modules/aioskybell/default.nix
index 5f8f65031432..3ac4d667e3bd 100644
--- a/pkgs/development/python-modules/aioskybell/default.nix
+++ b/pkgs/development/python-modules/aioskybell/default.nix
@@ -8,7 +8,7 @@
   fetchFromGitHub,
   pytest-asyncio,
   pytest-freezegun,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   setuptools,
 }:
 
@@ -41,7 +41,7 @@ buildPythonPackage (finalAttrs: {
     aresponses
     pytest-asyncio
     pytest-freezegun
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTests = [
