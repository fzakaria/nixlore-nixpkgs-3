From: "taku0" <mxxouy6x3m_github@tatapa.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] scala: Bump up version from 2.11.2 to 2.11.4
Date: Fri, 31 Oct 2014 13:38:19 +0000
Message-ID: <4753.patch.2ee464a83d81@nixpkgs.nixlore.dev>
In-Reply-To: <4753@nixpkgs.nixlore.dev>
References: <4753@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/4753/commits/2ee464a83d819f97512a4dc099bc8265ed9b4bab
X-GitHub-Login: taku0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/scala/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/compilers/scala/default.nix b/pkgs/development/compilers/scala/default.nix
index b1b8cc1fcab8..fc4ca72ff55d 100644
--- a/pkgs/development/compilers/scala/default.nix
+++ b/pkgs/development/compilers/scala/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, makeWrapper, jre }:
 
 stdenv.mkDerivation rec {
-  name = "scala-2.11.2";
+  name = "scala-2.11.4";
 
   src = fetchurl {
     url = "http://www.scala-lang.org/files/archive/${name}.tgz";
-    sha256 = "0mnjhjiixjphr9v101v408815hkl6hlghx9h7lmmylv5z7gk3p8k";
+    sha256 = "0irm601naxdhy53icsspwd73sdnx27gbq65dysfd0d63klqmkvcc";
   };
 
   buildInputs = [ jre makeWrapper ] ;
