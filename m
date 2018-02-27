From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libxkbcommon: 0.7.2 -> 0.8.0
Date: Tue, 27 Feb 2018 05:48:07 +0000
Message-ID: <35819.patch.55fce78caa05@nixpkgs.nixlore.dev>
In-Reply-To: <35819@nixpkgs.nixlore.dev>
References: <35819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/35819/commits/55fce78caa05be57e200838261accd11f197d8f9
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Semi-automatic update. These checks were performed:

- built on NixOS
- found 0.8.0 with grep in /nix/store/c407i73r5wkcy0qff78s05ww45ik95cz-libxkbcommon-0.8.0
- found 0.8.0 in filename of file in /nix/store/c407i73r5wkcy0qff78s05ww45ik95cz-libxkbcommon-0.8.0

cc "@garbas @ttuegel"
---
 pkgs/development/libraries/libxkbcommon/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/libxkbcommon/default.nix b/pkgs/development/libraries/libxkbcommon/default.nix
index e730cc6eaabf..372a0538ceaa 100644
--- a/pkgs/development/libraries/libxkbcommon/default.nix
+++ b/pkgs/development/libraries/libxkbcommon/default.nix
@@ -1,11 +1,11 @@
 { stdenv, fetchurl, pkgconfig, yacc, flex, xkeyboard_config, libxcb, libX11 }:
 
 stdenv.mkDerivation rec {
-  name = "libxkbcommon-0.7.2";
+  name = "libxkbcommon-0.8.0";
 
   src = fetchurl {
     url = "http://xkbcommon.org/download/${name}.tar.xz";
-    sha256 = "1n5rv5n210kjnkyrvbh04gfwaa7zrmzy1393p8nyqfw66lkxr918";
+    sha256 = "0vgy84vfbig5bqznr137h5arjidnfwrxrdli0pxyn2jfn1fjcag8";
   };
 
   outputs = [ "out" "dev" ];
