From: "Artyom Shalkhakov" <artyom.shalkhakov@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Bumping ATS/Postiats version to 0.0.5.
Date: Sun, 09 Feb 2014 15:32:43 +0000
Message-ID: <1719.patch.52e99bc723cd@nixpkgs.nixlore.dev>
In-Reply-To: <1719@nixpkgs.nixlore.dev>
References: <1719@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1719/commits/52e99bc723cd7b481d3f66612e518fd88a3c54df
X-GitHub-Login: ashalkhakov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/ats2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/ats2/default.nix b/pkgs/development/compilers/ats2/default.nix
index 0f46b7aeb6dc..ae9a202a529e 100644
--- a/pkgs/development/compilers/ats2/default.nix
+++ b/pkgs/development/compilers/ats2/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, gmp }:
 
-let version = "0.0.3"; in stdenv.mkDerivation {
+let version = "0.0.5"; in stdenv.mkDerivation {
   name = "ats2-postiats-${version}";
 
   src = fetchurl {
     url = "mirror://sourceforge/ats2-lang/ATS2-Postiats-${version}.tgz";
-    sha256 = "0hq63zrmm92j5ffnsmylhhllm8kgjpjkaj4xvzz1zlshz39lijxp";
+    sha256 = "1rzcqc7fwqf0y4cc14lr282r25s66jygf6cxrnf5l8p5p550l0dl";
   };
 
   buildInputs = [ gmp ];
