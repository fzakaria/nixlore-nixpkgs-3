From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/66] python3Packages.python-bsblan: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:26 +0000
Message-ID: <608646.patch.0f50f8274c10@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/0f50f8274c10a95539417b83512f32e2b6a65324
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201526.Th6kQUI6EZDbLXyt3oPX1vKge5qyyenZXu4dqY5qME4@z>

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
 
