From: "teto" <886074+teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.docling-core: 2.105.0 -> 2.110.0
Date: Sun, 20 Dec 2026 18:31:31 +0000
Message-ID: <605155.patch.5489d968e3bc@nixpkgs.nixlore.dev>
In-Reply-To: <605155@nixpkgs.nixlore.dev>
References: <605155@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605155/commits/5489d968e3bc9fb41169079c9ea143ac50ff2bb9
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/docling-core/default.nix | 6 ++----
 1 file changed, 2 insertions(+), 4 deletions(-)

diff --git a/pkgs/development/python-modules/docling-core/default.nix b/pkgs/development/python-modules/docling-core/default.nix
index 53de7b5edf81..f84132cb0820 100644
--- a/pkgs/development/python-modules/docling-core/default.nix
+++ b/pkgs/development/python-modules/docling-core/default.nix
@@ -31,20 +31,19 @@
   jsondiff,
   opencv-python-headless,
   pytestCheckHook,
-  saxonche,
   universal-pathlib,
 }:
 
 buildPythonPackage (finalAttrs: {
   pname = "docling-core";
-  version = "2.105.0";
+  version = "2.110.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "docling-project";
     repo = "docling-core";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-1e98ahll1NI6tklVmglTtbKzEFNQNqkniG5NhlcQ3d8=";
+    hash = "sha256-xJntt8uAztNJ2c2y3xNe1QRENv7kVVqV9D74mFGot3Q=";
   };
 
   build-system = [
@@ -87,7 +86,6 @@ buildPythonPackage (finalAttrs: {
     # reference files are generated with it: https://github.com/docling-project/docling-core/pull/562
     opencv-python-headless
     pytestCheckHook
-    saxonche
     universal-pathlib
   ];
 
