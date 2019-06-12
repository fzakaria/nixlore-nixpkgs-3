From: "Sergio Olivares" <sergiosoriaolivares@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] chromedriver: 2.46 -> 75.0.3770.8
Date: Wed, 12 Jun 2019 13:29:27 +0000
Message-ID: <63034.patch.8981fa0d175c@nixpkgs.nixlore.dev>
In-Reply-To: <63034@nixpkgs.nixlore.dev>
References: <63034@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/63034/commits/8981fa0d175c5dede2e71757106a947b33c0da64
X-GitHub-Login: sergiosoriaolivares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/selenium/chromedriver/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/tools/selenium/chromedriver/default.nix b/pkgs/development/tools/selenium/chromedriver/default.nix
index 50aad7a013a9..8e5efd234083 100644
--- a/pkgs/development/tools/selenium/chromedriver/default.nix
+++ b/pkgs/development/tools/selenium/chromedriver/default.nix
@@ -6,12 +6,12 @@ let
   allSpecs = {
     "x86_64-linux" = {
       system = "linux64";
-      sha256 = "0iq015nyhdn1z50aj6k2d38cf1vbp59x7qi48aikb4z1h3h1j6a6";
+      sha256 = "1v759ymxc3ifmm29bsijc38927mcf2ih6vwkvscinjsyf4x6wps5";
     };
 
     "x86_64-darwin" = {
       system = "mac64";
-      sha256 = "0bf59g7vx7qbz9lx6wgk82zjbf8isag1n3lbi0gw4b2bgv8md8ia";
+      sha256 = "15svbxb7xzr2s5pm5gs77pby4i2i8z734rgcjgn6hk8s070sg8i0";
     };
   };
 
@@ -28,7 +28,7 @@ let
 in
 stdenv.mkDerivation rec {
   name = "chromedriver-${version}";
-  version = "2.46";
+  version = "75.0.3770.8";
 
   src = fetchurl {
     url = "https://chromedriver.storage.googleapis.com/${version}/chromedriver_${spec.system}.zip";
