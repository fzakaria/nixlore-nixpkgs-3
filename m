From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.sphinx-click: 6.2.0 -> 6.3.0
Date: Mon, 28 Dec 2026 04:31:53 +0000
Message-ID: <608348.patch.972e4d1cadf8@nixpkgs.nixlore.dev>
In-Reply-To: <608348@nixpkgs.nixlore.dev>
References: <608348@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608348/commits/972e4d1cadf83b045441dd9473c2af8669bbc1d0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sphinx-click/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sphinx-click/default.nix b/pkgs/development/python-modules/sphinx-click/default.nix
index ea1ab65ae52e..45c51967eec0 100644
--- a/pkgs/development/python-modules/sphinx-click/default.nix
+++ b/pkgs/development/python-modules/sphinx-click/default.nix
@@ -17,7 +17,7 @@
 
 buildPythonPackage rec {
   pname = "sphinx-click";
-  version = "6.2.0";
+  version = "6.3.0";
   pyproject = true;
 
   build-system = [
@@ -55,7 +55,7 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "sphinx_click";
-    hash = "sha256-/Hi0FUpOUVlGLjbeVbhkN0fabNqGs7Uqi7YiieYDd2w=";
+    hash = "sha256-K/+LeTyf/WVglAnhWmXx8BnK8CrRYOvog3sfpOG8G8A=";
   };
 
   meta = {
