From: "Alexei Boronine" <alexei.boronine@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mbedtls: 2.3.0 -> 2.4.0
Date: Sun, 11 Dec 2016 08:09:52 +0000
Message-ID: <21056.patch.63dbcdbdb9e0@nixpkgs.nixlore.dev>
In-Reply-To: <21056@nixpkgs.nixlore.dev>
References: <21056@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21056/commits/63dbcdbdb9e0d6826bc54757867e1e957023c3e7
X-GitHub-Login: boronine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/mbedtls/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/mbedtls/default.nix b/pkgs/development/libraries/mbedtls/default.nix
index fab18516168d..ebab4850be46 100644
--- a/pkgs/development/libraries/mbedtls/default.nix
+++ b/pkgs/development/libraries/mbedtls/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, perl }:
 
 stdenv.mkDerivation rec {
-  name = "mbedtls-2.3.0";
+  name = "mbedtls-2.4.0";
 
   src = fetchurl {
     url = "https://tls.mbed.org/download/${name}-gpl.tgz";
-    sha256 = "0jfb20crlcp67shp9p8cy6vmwdjkxb0rqfbi5l5yggbrywa708r1";
+    sha256 = "0gwyxsz7av8fyzrz4zxhcy9jmszlvg9zskz3srar75lg0bhg1vw0";
   };
 
   nativeBuildInputs = [ perl ];
