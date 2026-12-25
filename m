From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rendercanvas: 2.7.2 -> 3.1.2
Date: Fri, 25 Dec 2026 16:14:45 +0000
Message-ID: <607278.patch.631efd226a36@nixpkgs.nixlore.dev>
In-Reply-To: <607278@nixpkgs.nixlore.dev>
References: <607278@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607278/commits/631efd226a362d55f3f2d949a6ffb51b6ffb249c
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/pygfx/rendercanvas/compare/v2.7.2...v3.1.2

Changelog: https://github.com/pygfx/rendercanvas/releases/tag/v3.1.2
---
 pkgs/development/python-modules/rendercanvas/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/rendercanvas/default.nix b/pkgs/development/python-modules/rendercanvas/default.nix
index d048419cbee9..0c079d252a7e 100644
--- a/pkgs/development/python-modules/rendercanvas/default.nix
+++ b/pkgs/development/python-modules/rendercanvas/default.nix
@@ -18,14 +18,14 @@
 }:
 buildPythonPackage rec {
   pname = "rendercanvas";
-  version = "2.7.2";
+  version = "3.1.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pygfx";
     repo = "rendercanvas";
     tag = "v${version}";
-    hash = "sha256-ht9oFB1pQu+NGQ7CIE+5iWM6NSd8gpgrSgeclGDZJDs=";
+    hash = "sha256-HebP5V5wXQK3laWOQtdgatRA+JJH3XlDOBBgJhTZSL0=";
   };
 
   postPatch = ''
