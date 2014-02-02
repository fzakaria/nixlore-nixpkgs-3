From: "Linquize" <linquize@yahoo.com.hk>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] Update libcangjie 1.1
Date: Sun, 02 Feb 2014 11:44:08 +0000
Message-ID: <1664.patch.cbb856cb9445@nixpkgs.nixlore.dev>
In-Reply-To: <1664@nixpkgs.nixlore.dev>
References: <1664@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1664/commits/cbb856cb944540f03dfba043140eebb865bb741a
X-GitHub-Login: linquize
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/libcangjie/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/libraries/libcangjie/default.nix b/pkgs/development/libraries/libcangjie/default.nix
index 695c0fa1a325..34441d8fa7f8 100644
--- a/pkgs/development/libraries/libcangjie/default.nix
+++ b/pkgs/development/libraries/libcangjie/default.nix
@@ -1,11 +1,11 @@
 { stdenv, autoconf, automake, libtool, m4, fetchurl, bash, pkgconfig, sqlite }:
 
 stdenv.mkDerivation rec {
-  name = "libcangjie-1.0";
+  name = "libcangjie-1.1";
 
   src = fetchurl {
-    url = "https://github.com/Cangjians/libcangjie/archive/v1.0.tar.gz";
-    sha256 = "15la1pxa2fvhznlbkl32qp2cgd602bvrx2zmahybypbfik0cgqk1";
+    url = "https://github.com/Cangjians/libcangjie/archive/v1.1.tar.gz";
+    sha256 = "1iy57vlmwgai9763adx6q4fisg2c63cmp31d1cd8mk00c222bw1z";
   };
 
   buildInputs = [ automake autoconf libtool m4 pkgconfig sqlite ];
