From: =?utf-8?q?Jos=C3=A9_Romildo_Malaquias?= <malaquias@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/8] enlightenment.efl: avahi is not enabled by default
Date: Wed, 13 May 2020 18:55:26 +0000
Message-ID: <87757.patch.9f3f8088ac6d@nixpkgs.nixlore.dev>
In-Reply-To: <87757@nixpkgs.nixlore.dev>
References: <87757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87757/commits/9f3f8088ac6d343dbbc216cf03c6720ba937d581
X-GitHub-Login: romildo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/enlightenment/efl.nix | 2 --
 1 file changed, 2 deletions(-)

diff --git a/pkgs/desktops/enlightenment/efl.nix b/pkgs/desktops/enlightenment/efl.nix
index c147766c2a0a..07443cfd7815 100644
--- a/pkgs/desktops/enlightenment/efl.nix
+++ b/pkgs/desktops/enlightenment/efl.nix
@@ -5,7 +5,6 @@
 , pkgconfig
 , SDL2
 , alsaLib
-, avahi
 , bullet
 , check
 , curl
@@ -70,7 +69,6 @@ stdenv.mkDerivation rec {
   ];
 
   buildInputs = [
-    avahi
     fontconfig
     freetype
     giflib
