From: "Dmitry Kalinkin" <dmitry.kalinkin@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] bayescan: minor formatting fixes
Date: Fri, 06 Sep 2019 08:35:57 +0000
Message-ID: <68191.patch.982ae89f08af@nixpkgs.nixlore.dev>
In-Reply-To: <68191@nixpkgs.nixlore.dev>
References: <68191@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68191/commits/982ae89f08af371680f79c21658238bd81605920
X-GitHub-Login: bzizou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/applications/science/biology/bayescan/default.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/applications/science/biology/bayescan/default.nix b/pkgs/applications/science/biology/bayescan/default.nix
index da408167ed7f..cbccc8fe3f10 100644
--- a/pkgs/applications/science/biology/bayescan/default.nix
+++ b/pkgs/applications/science/biology/bayescan/default.nix
@@ -1,9 +1,9 @@
-{stdenv, fetchurl, unzip, llvmPackages}:
+{ stdenv, fetchurl, unzip, llvmPackages }:
 
 stdenv.mkDerivation rec {
-
   pname = "bayescan";
   version = "2.1";
+
   src = fetchurl {
     url = "http://cmpg.unibe.ch/software/BayeScan/files/BayeScan${version}.zip";
     sha256 = "0ismima8j8z0zj9yc267rpf7z90w57b2pbqzjnayhc3ab8mcbfy6";
@@ -31,9 +31,9 @@ stdenv.mkDerivation rec {
 
   meta = with stdenv.lib; {
     description = "Detecting natural selection from population-based genetic data";
-    homepage    = "http://cmpg.unibe.ch/software/BayeScan";
+    homepage = "http://cmpg.unibe.ch/software/BayeScan";
     license = licenses.gpl2;
     maintainers = [ maintainers.bzizou ];
-    platforms   = stdenv.lib.platforms.all;
+    platforms = stdenv.lib.platforms.all;
   };
 }
