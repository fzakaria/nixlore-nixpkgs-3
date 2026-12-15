From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.jupyterlite-core: 0.8.8 -> 0.9.0
Date: Tue, 15 Dec 2026 02:21:42 +0000
Message-ID: <602611.patch.ff9488d71bd6@nixpkgs.nixlore.dev>
In-Reply-To: <602611@nixpkgs.nixlore.dev>
References: <602611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602611/commits/ff9488d71bd6f2f9a17ba3ecfa8f5c91e585f158
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/jupyterlite-core/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/jupyterlite-core/default.nix b/pkgs/development/python-modules/jupyterlite-core/default.nix
index a7522a48394c..d110bed2ffe8 100644
--- a/pkgs/development/python-modules/jupyterlite-core/default.nix
+++ b/pkgs/development/python-modules/jupyterlite-core/default.nix
@@ -15,14 +15,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "jupyterlite-core";
-  version = "0.8.8";
+  version = "0.9.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jupyterlite";
     repo = "jupyterlite";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5V4JtPBehL8op3SLdY1wVDaOzaAgBzo1RDu6BvKvwVE=";
+    hash = "sha256-yuNJlVxcorcGLrHQW0oZsrpWWQEaOPQXFyHpPz36+iw=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/py/jupyterlite-core";
