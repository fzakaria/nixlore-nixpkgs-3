From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/19] python3Packages.pylamarzocco: 2.6.0 -> 2.6.1
Date: Sat, 19 Dec 2026 22:23:44 +0000
Message-ID: <604828.patch.a116f998c45a@nixpkgs.nixlore.dev>
In-Reply-To: <604828@nixpkgs.nixlore.dev>
References: <604828@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604828/commits/a116f998c45ad27e798a69925d0dee13f603fdd3
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261219222344.Fi3B96pcySy-LTadtM3ylYl-t9SWZuc8IvvseVRjWik@z>

Diff: https://github.com/zweckj/pylamarzocco/compare/v2.6.0...v2.6.1

Changelog: https://github.com/zweckj/pylamarzocco/releases/tag/v2.6.1
---
 pkgs/development/python-modules/pylamarzocco/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylamarzocco/default.nix b/pkgs/development/python-modules/pylamarzocco/default.nix
index 45f1e7e0ad2b..d027bfe7df3e 100644
--- a/pkgs/development/python-modules/pylamarzocco/default.nix
+++ b/pkgs/development/python-modules/pylamarzocco/default.nix
@@ -17,14 +17,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylamarzocco";
-  version = "2.6.0";
+  version = "2.6.1";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "zweckj";
     repo = "pylamarzocco";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-y8IdKWw8R4+aD4PzjSx5ym71/zqL+Q6/g3FL85XgwbU=";
+    hash = "sha256-JgCH16mMpKlvjrHka2RQRMQcLBeauRTTyoKMUIp+ipU=";
   };
 
   build-system = [ setuptools ];
