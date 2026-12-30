From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.moyopy: 0.22.3 -> 0.23.0
Date: Wed, 30 Dec 2026 12:08:07 +0000
Message-ID: <609406.patch.c15ae85f72a8@nixpkgs.nixlore.dev>
In-Reply-To: <609406@nixpkgs.nixlore.dev>
References: <609406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609406/commits/c15ae85f72a86d8daf34575061e6de0126fe476b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/moyopy/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/moyopy/default.nix b/pkgs/development/python-modules/moyopy/default.nix
index 655222511c37..6d30bcdc1307 100644
--- a/pkgs/development/python-modules/moyopy/default.nix
+++ b/pkgs/development/python-modules/moyopy/default.nix
@@ -16,14 +16,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "moyopy";
-  version = "0.22.3";
+  version = "0.23.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "spglib";
     repo = "moyo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-PE5wpza+wbKIxz8mUI7NLtN4ziYAQ9XnEdc2pAZ8+o4=";
+    hash = "sha256-3hCd05rYjjH1vUUC6/EhSp7lRwz/jTpjq4dvASQV1wI=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/moyopy";
@@ -46,7 +46,7 @@ buildPythonPackage (finalAttrs: {
       sourceRoot
       cargoRoot
       ;
-    hash = "sha256-IXmngnpyA9j+9LsKAUIMByW/VTiizq0ahUNPI0W1SRQ=";
+    hash = "sha256-6YXLwyU/UP+Z7uWfb9dA9i6HCONBo8JeP5ITy/vu5wk=";
   };
 
   build-system = [
