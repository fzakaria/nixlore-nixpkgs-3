From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 41/59] python3Packages.aionotion: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:25 +0000
Message-ID: <608646.patch.48e8a73eac31@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/48e8a73eac3163d0ea6dc367230f0462f3b8e713
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201525.EtteNMIlU7nW3XN_Wz0N4k2y1Nqquxw3lR-Amvxvbj8@z>

---
 pkgs/development/python-modules/aionotion/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aionotion/default.nix b/pkgs/development/python-modules/aionotion/default.nix
index 91bd28a3272c..04c2f52e027f 100644
--- a/pkgs/development/python-modules/aionotion/default.nix
+++ b/pkgs/development/python-modules/aionotion/default.nix
@@ -12,7 +12,7 @@
   pyjwt,
   pytest-aiohttp,
   pytest-asyncio,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   pytest-cov-stub,
   yarl,
 }:
@@ -59,7 +59,7 @@ buildPythonPackage rec {
     pytest-aiohttp
     pytest-asyncio
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   disabledTestPaths = [ "examples" ];
