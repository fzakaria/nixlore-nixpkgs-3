From: "Etienne Laurin" <etienne@atnnn.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] swiProlog: 6.6.6 -> 7.2.3
Date: Fri, 16 Sep 2016 15:34:35 +0000
Message-ID: <18668.patch.ff9208c37a21@nixpkgs.nixlore.dev>
In-Reply-To: <18668@nixpkgs.nixlore.dev>
References: <18668@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/18668/commits/ff9208c37a21cf3b488e7bb6ca7d0abba7419b47
X-GitHub-Login: AtnNn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/compilers/swi-prolog/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/development/compilers/swi-prolog/default.nix b/pkgs/development/compilers/swi-prolog/default.nix
index c3e77152b3e0..b6d6388c74b9 100644
--- a/pkgs/development/compilers/swi-prolog/default.nix
+++ b/pkgs/development/compilers/swi-prolog/default.nix
@@ -4,14 +4,14 @@
 }:
 
 let
-  version = "6.6.6";
+  version = "7.2.3";
 in
 stdenv.mkDerivation {
   name = "swi-prolog-${version}";
 
   src = fetchurl {
-    url = "http://www.swi-prolog.org/download/stable/src/pl-${version}.tar.gz";
-    sha256 = "0vcrfskm2hyhv30lxr6v261myb815jc3bgmcn1lgsc9g9qkvp04z";
+    url = "http://www.swi-prolog.org/download/stable/src/swipl-${version}.tar.gz";
+    sha256 = "1da6sr8pz1zffs79nfa1d25a11ibhalm1vdwsb17p265nx8psra3";
   };
 
   buildInputs = [ gmp readline openssl libjpeg unixODBC libXinerama
