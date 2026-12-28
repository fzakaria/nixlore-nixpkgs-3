From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 47/74] python3Packages.python-hotspring: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:31 +0000
Message-ID: <608646.patch.84ae26dcb02b@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/84ae26dcb02bad8e181036ee55b9018f5af9577d
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201531.gILBNZ4-5_IcYyYit_Tkv4vDy02iwk2R6Ih7fVPggVk@z>

---
 pkgs/development/python-modules/python-hotspring/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/python-hotspring/default.nix b/pkgs/development/python-modules/python-hotspring/default.nix
index c7a95947fa55..0eb75a16514b 100644
--- a/pkgs/development/python-modules/python-hotspring/default.nix
+++ b/pkgs/development/python-modules/python-hotspring/default.nix
@@ -9,7 +9,7 @@
   pyprojectVersionPatchHook,
   pytest-asyncio,
   pytest-cov-stub,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   python-backoff,
   syrupy,
   yarl,
@@ -42,7 +42,7 @@ buildPythonPackage (finalAttrs: {
     aresponses
     pytest-asyncio
     pytest-cov-stub
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
