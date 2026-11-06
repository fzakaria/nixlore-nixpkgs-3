From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.rendercanvas: 2.7.2 -> 3.1.2
Date: Fri, 06 Nov 2026 09:03:16 +0000
Message-ID: <583932.patch.faaca64ecf52@nixpkgs.nixlore.dev>
In-Reply-To: <583932@nixpkgs.nixlore.dev>
References: <583932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583932/commits/faaca64ecf5229dba0d53b574ae20d8192a710a6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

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
