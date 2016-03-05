From: "tv" <tv@krebsco.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] exim: 4.86 -> 4.86.2
Date: Sat, 05 Mar 2016 13:46:38 +0000
Message-ID: <13689.patch.62c29a96be94@nixpkgs.nixlore.dev>
In-Reply-To: <13689@nixpkgs.nixlore.dev>
References: <13689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13689/commits/62c29a96be94bd1eb6d2a8dc780904e46172a2ec
X-GitHub-Login: 4z3
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/servers/mail/exim/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/servers/mail/exim/default.nix b/pkgs/servers/mail/exim/default.nix
index 6f2b65fd9b7d..d8d1f0dc3a7c 100644
--- a/pkgs/servers/mail/exim/default.nix
+++ b/pkgs/servers/mail/exim/default.nix
@@ -1,11 +1,11 @@
 { coreutils, fetchurl, db, openssl, pcre, perl, pkgconfig, stdenv }:
 
 stdenv.mkDerivation rec {
-  name = "exim-4.86";
+  name = "exim-4.86.2";
 
   src = fetchurl {
     url = "http://mirror.switch.ch/ftp/mirror/exim/exim/exim4/${name}.tar.bz2";
-    sha256 = "0mn4bxih9slrmll5262ayhf41ji43pjf1rv0y6xpy6x55v7g5k7i";
+    sha256 = "1cvfcc1hi60lydv8h3a2rxlfc0v2nflwpvzjj7h7cdsqs2pxwmkp";
   };
 
   buildInputs = [ coreutils db openssl pcre perl pkgconfig ];
