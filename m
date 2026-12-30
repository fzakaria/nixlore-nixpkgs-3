From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.enocean-async: 0.20.7 -> 0.23.0
Date: Wed, 30 Dec 2026 10:40:42 +0000
Message-ID: <609386.patch.597598902329@nixpkgs.nixlore.dev>
In-Reply-To: <609386@nixpkgs.nixlore.dev>
References: <609386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609386/commits/5975989023291e10488ff81079d9a8dfeded6e2f
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/enocean-async/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/enocean-async/default.nix b/pkgs/development/python-modules/enocean-async/default.nix
index d0a03280bd5f..2ce15487d27d 100644
--- a/pkgs/development/python-modules/enocean-async/default.nix
+++ b/pkgs/development/python-modules/enocean-async/default.nix
@@ -12,7 +12,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "enocean-async";
-  version = "0.20.7";
+  version = "0.23.0";
   pyproject = true;
 
   disabled = pythonOlder "3.14";
@@ -21,7 +21,7 @@ buildPythonPackage (finalAttrs: {
     owner = "henningkerstan";
     repo = "enocean-async";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-D5tME+dR3r+haEh4/HXN69fvIbpE20I0GjFAqqYIqZE=";
+    hash = "sha256-oSrFGByrI8drnJQJ+WdEYi6Sx4USFlV4x+iiBP59p8A=";
   };
 
   build-system = [ setuptools ];
