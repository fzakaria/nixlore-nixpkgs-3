From: "Balaji Sivaraman" <sivaraman.balaji@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala: update from 2.11.1 to 2.11.3
Date: Wed, 22 Oct 2014 09:20:19 +0000
Message-ID: <4612.patch.4507aeb20015@nixpkgs.nixlore.dev>
In-Reply-To: <4612@nixpkgs.nixlore.dev>
References: <4612@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4612/commits/4507aeb20015979d85e4df2610c8d00969173e2c
X-GitHub-Login: balajisivaraman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/scala/default.nix b/pkgs/development/compilers/scala/default.nix
index c556870d519f..81f961f2dc3a 100644
--- a/pkgs/development/compilers/scala/default.nix
+++ b/pkgs/development/compilers/scala/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, makeWrapper, jre }:
 
 stdenv.mkDerivation rec {
-  name = "scala-2.11.1";
+  name = "scala-2.11.3";
 
   src = fetchurl {
     url = "http://www.scala-lang.org/files/archive/${name}.tgz";
-    sha256 = "1vjsmqjwpxavyj29wrbvvx7799fsa65d4iha5mj63cgs8qp605gk";
+    sha256 = "0czap2vji1dhljymd51kdwmikmrmayvzm71dn88kdv92ba69kqwi";
   };
 
   buildInputs = [ jre makeWrapper ] ;
