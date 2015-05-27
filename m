From: =?utf-8?q?Ragnar_Dahl=C3=A9n?= <r.dahlen@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] boot: Update version from 2.0.0-rc14 to 2.0.0.
Date: Wed, 27 May 2015 19:40:48 +0000
Message-ID: <8024.patch.9cb63367dc64@nixpkgs.nixlore.dev>
In-Reply-To: <8024@nixpkgs.nixlore.dev>
References: <8024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/8024/commits/9cb63367dc64b2cae8a84faaf0b297d18845cc44
X-GitHub-Login: ragnard
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/build-managers/boot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/build-managers/boot/default.nix b/pkgs/development/tools/build-managers/boot/default.nix
index 6ae4da408c0e..d4fddbb1791a 100644
--- a/pkgs/development/tools/build-managers/boot/default.nix
+++ b/pkgs/development/tools/build-managers/boot/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchurl, makeWrapper, jdk }:
 
 stdenv.mkDerivation rec {
-  version = "2.0.0-rc14";
+  version = "2.0.0";
   name = "boot-${version}";
 
   src = fetchurl {
