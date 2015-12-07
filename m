From: "Tim Steinbach" <steinbach.tim@googlemail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/15] kotlin: 1.0.0-beta-3594 -> 1.0.0-beta-3595
Date: Mon, 07 Dec 2015 15:06:13 +0000
Message-ID: <11525.patch.bf161f13a078@nixpkgs.nixlore.dev>
In-Reply-To: <11525@nixpkgs.nixlore.dev>
References: <11525@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/11525/commits/bf161f13a078eab4319b66f7af55bda570c32f33
X-GitHub-Login: NeQuissimus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/kotlin/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/kotlin/default.nix b/pkgs/development/compilers/kotlin/default.nix
index 8c21fb9e2634..e97309f9252c 100644
--- a/pkgs/development/compilers/kotlin/default.nix
+++ b/pkgs/development/compilers/kotlin/default.nix
@@ -1,12 +1,12 @@
 { stdenv, fetchurl, makeWrapper, jre, unzip, which }:
 
 stdenv.mkDerivation rec {
-  version = "1.0.0-beta-3594";
+  version = "1.0.0-beta-3595";
   name = "kotlin-${version}";
 
   src = fetchurl {
     url = "https://github.com/JetBrains/kotlin/releases/download/build-${version}/kotlin-compiler-${version}.zip";
-    sha256 = "a633dc27bc9bc87174835ea47d5be8ec73e0a673bb46c4b9a5a784db95f3c733";
+    sha256 = "1ed750a169a411349852a102d5a9c23aec656acb76d51018a4933741eb846fae";
   };
 
   propagatedBuildInputs = [ jre which ] ;
