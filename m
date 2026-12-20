From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.opendal: 0.47.12 -> 0.48.0
Date: Sun, 20 Dec 2026 04:00:14 +0000
Message-ID: <604929.patch.2c217b305c67@nixpkgs.nixlore.dev>
In-Reply-To: <604929@nixpkgs.nixlore.dev>
References: <604929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604929/commits/2c217b305c6703fd751acf19c8290efc03b74174
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/opendal/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/opendal/default.nix b/pkgs/development/python-modules/opendal/default.nix
index dfe6d9f04efd..ccc6ae4ef1cd 100644
--- a/pkgs/development/python-modules/opendal/default.nix
+++ b/pkgs/development/python-modules/opendal/default.nix
@@ -13,12 +13,12 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "opendal";
-  version = "0.47.12";
+  version = "0.48.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-VD+lhXhYASu7V8C6hzQgnUo+UxWZypdu4j3GCSDfzZU=";
+    hash = "sha256-BGggGmn6qJstzbo9+Bss0+2BCDNCg9uVufIn/Zq3jAY=";
   };
 
   cargoRoot = "bindings/python";
@@ -30,7 +30,7 @@ buildPythonPackage (finalAttrs: {
       src
       cargoRoot
       ;
-    hash = "sha256-Lg6drXQLgmVKODmnK2FPaXLCoHtySx3ayfYhl8pEU38=";
+    hash = "sha256-YuUK2GRPZAmCOkEYegQPTrW3E0LFh4Ly1oC9tbRpPrk=";
   };
 
   env = {
