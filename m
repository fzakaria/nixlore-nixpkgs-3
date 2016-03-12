From: "Nikolay Amiantov" <ab@fmap.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/8] enlightenment.emotion: 1.16.0 -> 1.17.0
Date: Sat, 12 Mar 2016 00:08:03 +0000
Message-ID: <13850.patch.94a2187cc001@nixpkgs.nixlore.dev>
In-Reply-To: <13850@nixpkgs.nixlore.dev>
References: <13850@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/13850/commits/94a2187cc001ee50d6dfdda4e75095a7e9d6df57
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/emotion.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/emotion.nix b/pkgs/desktops/enlightenment/emotion.nix
index 282ef81ab4e2..39b3b1620751 100644
--- a/pkgs/desktops/enlightenment/emotion.nix
+++ b/pkgs/desktops/enlightenment/emotion.nix
@@ -1,10 +1,10 @@
 { stdenv, fetchurl, pkgconfig, efl, vlc }:
 stdenv.mkDerivation rec {
   name = "emotion_generic_players-${version}";
-  version = "1.16.0";
+  version = "1.17.0";
   src = fetchurl {
     url = "http://download.enlightenment.org/rel/libs/emotion_generic_players/${name}.tar.xz";
-    sha256 = "163ay26c6dx49m1am7vsxxn0gy877zhayxq0yxn9zkbq2srzvjym";
+    sha256 = "03kaql95mk0c5j50v3c5i5lmlr3gz7xlh8p8q87xz8zf9j5h1pp7";
   };
   buildInputs = [ pkgconfig efl vlc ];
   NIX_CFLAGS_COMPILE = [ "-I${efl}/include/eo-1" ];
