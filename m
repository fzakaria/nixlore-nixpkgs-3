From: "Benjamin Podszun" <dar@darklajid.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] nixpkgs: Bump lftp to 4.4.16
Date: Thu, 08 May 2014 18:55:21 +0000
Message-ID: <2579.patch.69188e87c3d8@nixpkgs.nixlore.dev>
In-Reply-To: <2579@nixpkgs.nixlore.dev>
References: <2579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2579/commits/69188e87c3d8fb90275120e2af973b229a76ae8a
X-GitHub-Login: darklajid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/tools/networking/lftp/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/tools/networking/lftp/default.nix b/pkgs/tools/networking/lftp/default.nix
index 434ddbce3e71..7a369744525c 100644
--- a/pkgs/tools/networking/lftp/default.nix
+++ b/pkgs/tools/networking/lftp/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, gnutls, pkgconfig, readline, zlib, xz }:
 
 stdenv.mkDerivation rec {
-  name = "lftp-4.4.15";
+  name = "lftp-4.4.16";
 
   src = fetchurl {
     url = "http://lftp.yar.ru/ftp/${name}.tar.gz";
-    sha256 = "1iw0xvvi9wr7grm6dwbxgm8ms98pg5skj44q477gxzrrff9dvvvp";
+    sha256 = "1wivcynm4pc18vj4x6r2saczk34ds3slagmz3y3b04rzklplf7s4";
   };
 
   patches = [ ./no-gets.patch ];
