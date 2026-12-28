From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 66/74] python3Packages.pysnooz: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:50 +0000
Message-ID: <608646.patch.5e995ffa067e@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/5e995ffa067e997baa964e6e97a989e2b64709ac
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201550.Yxa1HaMA0Xeu88h0sXid8yCTDNVuoSkahdLU5Kic2Jk@z>

---
 pkgs/development/python-modules/pysnooz/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysnooz/default.nix b/pkgs/development/python-modules/pysnooz/default.nix
index 7a9f1f7a976e..eb20bf89dd4f 100644
--- a/pkgs/development/python-modules/pysnooz/default.nix
+++ b/pkgs/development/python-modules/pysnooz/default.nix
@@ -12,7 +12,7 @@
   pytest-asyncio_0,
   pytest-cov-stub,
   pytest-mock,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   transitions,
 }:
 
@@ -50,7 +50,7 @@ buildPythonPackage rec {
     pytest-asyncio_0
     pytest-cov-stub
     pytest-mock
-    pytestCheckHook
+    pytest9_1CheckHook
   ];
 
   pythonImportsCheck = [ "pysnooz" ];
