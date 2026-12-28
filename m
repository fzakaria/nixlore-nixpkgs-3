From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 46/59] python3Packages.energyzero: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:30 +0000
Message-ID: <608646.patch.cdafa5b60337@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/cdafa5b603376dd3fc5eb5e4373bc0ca588ce1b1
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201530.rQG14B9lldn8AMCYfZGvy4nExtPKFqTbnZCp-SoU8ww@z>

---
 pkgs/development/python-modules/energyzero/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/energyzero/default.nix b/pkgs/development/python-modules/energyzero/default.nix
index 8b64ecd60b1a..6c57d17a0875 100644
--- a/pkgs/development/python-modules/energyzero/default.nix
+++ b/pkgs/development/python-modules/energyzero/default.nix
@@ -8,7 +8,7 @@
   pytest-asyncio,
   pytest-cov-stub,
   pytest-freezer,
-  pytestCheckHook,
+  pytest9_1CheckHook,
   syrupy,
   uv-build,
   yarl,
@@ -47,7 +47,7 @@ buildPythonPackage rec {
     pytest-asyncio
     pytest-cov-stub
     pytest-freezer
-    pytestCheckHook
+    pytest9_1CheckHook
     syrupy
   ];
 
