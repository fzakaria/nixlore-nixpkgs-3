From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.jsonschema-rs: 0.61.2 -> 0.63.2
Date: Thu, 26 Nov 2026 14:40:43 +0000
Message-ID: <593662.patch.f35965af7284@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/f35965af72845955e51c4c5e2803a83f73ad9dc5
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144043.X-loFZ7uMcp6FALn_Zu7YAfb9OjJ-hXzlGFQnnv4KIs@z>

---
 pkgs/development/python-modules/jsonschema-rs/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/python-modules/jsonschema-rs/default.nix b/pkgs/development/python-modules/jsonschema-rs/default.nix
index e83746dfb656..2a3c1f9c7752 100644
--- a/pkgs/development/python-modules/jsonschema-rs/default.nix
+++ b/pkgs/development/python-modules/jsonschema-rs/default.nix
@@ -13,7 +13,7 @@
 
 buildPythonPackage rec {
   pname = "jsonschema-rs";
-  version = "0.61.2";
+  version = "0.63.2";
 
   pyproject = true;
 
@@ -21,12 +21,12 @@ buildPythonPackage rec {
   src = fetchPypi {
     inherit version;
     pname = "jsonschema_rs";
-    hash = "sha256-jqI2STRQwBPwldXU2dO45W+gFT+zBRB/mnE06ha89Ws=";
+    hash = "sha256-lYJX9ISBasDCL8Git79eGfFyR7aHt+kBkRFJlZYOl2g=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit pname version src;
-    hash = "sha256-nNu8ZJGRXyQ6I0INfKDWo7u/t9O0qrb//TRk0rfr0dQ=";
+    hash = "sha256-jRP4HoSLetcfHc2L4AQU6/cTbothoM0cJqKAhmk9U78=";
   };
 
   nativeBuildInputs = with rustPlatform; [
