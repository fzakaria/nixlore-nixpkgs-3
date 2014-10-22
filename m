From: "Balaji Sivaraman" <sivaraman.balaji@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala: Bump up version from 2.11.1 to 2.11.2
Date: Wed, 22 Oct 2014 13:59:16 +0000
Message-ID: <4616.patch.93fa6d456bb2@nixpkgs.nixlore.dev>
In-Reply-To: <4616@nixpkgs.nixlore.dev>
References: <4616@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4616/commits/93fa6d456bb2f8f594257d097cf7d4c3eeb5acd8
X-GitHub-Login: balajisivaraman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/scala/default.nix b/pkgs/development/compilers/scala/default.nix
index c556870d519f..b1b8cc1fcab8 100644
--- a/pkgs/development/compilers/scala/default.nix
+++ b/pkgs/development/compilers/scala/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, makeWrapper, jre }:
 
 stdenv.mkDerivation rec {
-  name = "scala-2.11.1";
+  name = "scala-2.11.2";
 
   src = fetchurl {
     url = "http://www.scala-lang.org/files/archive/${name}.tgz";
-    sha256 = "1vjsmqjwpxavyj29wrbvvx7799fsa65d4iha5mj63cgs8qp605gk";
+    sha256 = "0mnjhjiixjphr9v101v408815hkl6hlghx9h7lmmylv5z7gk3p8k";
   };
 
   buildInputs = [ jre makeWrapper ] ;
