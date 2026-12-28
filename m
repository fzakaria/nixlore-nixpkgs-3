From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 45/66] python3Packages.easyenergy: use pytest 9.1
Date: Mon, 28 Dec 2026 20:15:29 +0000
Message-ID: <608646.patch.ccda4e5c3b64@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/ccda4e5c3b64f01b3a2ad79de076ed9236a9d1e8
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201529.7ZVd09XzmASNvfdfjCyNVs9ciA9OLfHhXHzbLgIzYkk@z>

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
