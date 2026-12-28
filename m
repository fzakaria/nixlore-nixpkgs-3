From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/66] python3Packages.p1monitor: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:19 +0000
Message-ID: <608646.patch.dfd6bf1a7ecf@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/dfd6bf1a7ecf426b460dca354deb3b075d33c1e1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201519.GSffMZlPIY6o4AdK5ZM3UJJimsrLMAbwJeTiZqiPYDI@z>

---
 pkgs/development/python-modules/p1monitor/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/p1monitor/default.nix b/pkgs/development/python-modules/p1monitor/default.nix
index 5fae1879b76c..1b9fb6d61425 100644
--- a/pkgs/development/python-modules/p1monitor/default.nix
+++ b/pkgs/development/python-modules/p1monitor/default.nix
@@ -7,7 +7,7 @@
   poetry-core,
   pytest-asyncio,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy_5,
   yarl,
 }:
@@ -40,7 +40,7 @@ buildPythonPackage rec {
     aresponses
     pytest-asyncio
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy_5
   ];
 
