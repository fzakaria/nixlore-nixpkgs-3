From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 27/66] python3Packages.python-opensky: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:11 +0000
Message-ID: <608646.patch.f7586722851e@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/f7586722851e3015cd5df5a3c53f7a826d196ccb
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201511.bb7S7NBHkvTrbqViDRjf4ZAhbCvBbgn9HC8GbYkLdqs@z>

---
 pkgs/development/python-modules/python-opensky/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-opensky/default.nix b/pkgs/development/python-modules/python-opensky/default.nix
index 034fdcb6b102..9bc2c60a0caf 100644
--- a/pkgs/development/python-modules/python-opensky/default.nix
+++ b/pkgs/development/python-modules/python-opensky/default.nix
@@ -9,7 +9,7 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   yarl,
 }:
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     aresponses
     pytest-asyncio
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
