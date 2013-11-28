From: "Rommel M. Martinez" <rmm@meta.ph>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] Update chicken from 4.8.1 to 4.8.2.
Date: Thu, 28 Nov 2013 11:53:46 +0000
Message-ID: <1291.patch.8d021bc17d09@nixpkgs.nixlore.dev>
In-Reply-To: <1291@nixpkgs.nixlore.dev>
References: <1291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1291/commits/8d021bc17d09b843ef61dde9d3600b8c8c28c5eb
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/chicken/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/chicken/default.nix b/pkgs/development/compilers/chicken/default.nix
index deb93257df73..3ead194ed322 100644
--- a/pkgs/development/compilers/chicken/default.nix
+++ b/pkgs/development/compilers/chicken/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl }:
 
 stdenv.mkDerivation {
-  name = "chicken-4.8.1";
+  name = "chicken-4.8.2";
 
   meta = {
     homepage = http://www.call-cc.org/;
@@ -9,8 +9,8 @@ stdenv.mkDerivation {
   };
 
   src = fetchurl {
-    url = http://code.call-cc.org/dev-snapshots/2013/01/04/chicken-4.8.1.tar.gz;
-    md5 = "bd758ec7abeaeb4f4c92c290fb5f3db7";
+    url = http://code.call-cc.org/dev-snapshots/2013/08/08/chicken-4.8.2.tar.gz;
+    sha1 = "762cd246b3089fa206bbf74679172b1f5f90c812";
   };
 
   buildFlags = "PLATFORM=linux PREFIX=$(out) VARDIR=$(out)/var/lib";
