From: "Evan Danaher" <github@edanaher.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/13] Trivial cleanups from self-review.
Date: Sat, 17 Feb 2018 20:26:22 +0000
Message-ID: <35083.patch.bb0022a551da@nixpkgs.nixlore.dev>
In-Reply-To: <35083@nixpkgs.nixlore.dev>
References: <35083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35083/commits/bb0022a551dac393e2073faec8b3c8d4f16978cc
X-GitHub-Login: edanaher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/mobile/pebblesdk/pebble-libs.nix | 1 -
 pkgs/development/python-modules/pypng/default.nix | 2 +-
 2 files changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/development/mobile/pebblesdk/pebble-libs.nix b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
index ecce24a76ae0..84192c0b9cca 100644
--- a/pkgs/development/mobile/pebblesdk/pebble-libs.nix
+++ b/pkgs/development/mobile/pebblesdk/pebble-libs.nix
@@ -67,7 +67,6 @@ rec {
     src = fetchPypi {
       inherit pname version;
       sha256 = "155pf01ca6jrl9jyjr80fprnzjy33mxrnsdj1pjwiqzbab3zyrl3";
-
     };
 
     nativeBuildInputs = [ pytestrunner ];
diff --git a/pkgs/development/python-modules/pypng/default.nix b/pkgs/development/python-modules/pypng/default.nix
index e0663e1181a7..4c1d0e409701 100644
--- a/pkgs/development/python-modules/pypng/default.nix
+++ b/pkgs/development/python-modules/pypng/default.nix
@@ -13,7 +13,7 @@ buildPythonPackage rec {
   };
 
   meta = with lib; {
-    homepage = "https://github.com/drj11/pypng";
+    homepage = https://github.com/drj11/pypng;
     license = licenses.mit;
     description = "Pure Python PNG image encoder/decoder";
   };
