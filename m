From: "Domen Kozar" <domen@dev.si>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] keybinder: remove redundant arg
Date: Wed, 12 Mar 2014 16:57:57 +0000
Message-ID: <1931.patch.a48658c3c645@nixpkgs.nixlore.dev>
In-Reply-To: <1931@nixpkgs.nixlore.dev>
References: <1931@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1931/commits/a48658c3c645e8229202bff1e0dc715907b3318b
X-GitHub-Login: hrdinka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/keybinder/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/libraries/keybinder/default.nix b/pkgs/development/libraries/keybinder/default.nix
index 96a3c9a3a8d0..0cc875e2656f 100644
--- a/pkgs/development/libraries/keybinder/default.nix
+++ b/pkgs/development/libraries/keybinder/default.nix
@@ -1,5 +1,5 @@
 { stdenv, fetchurl, autoconf, automake, libtool, pkgconfig, gnome3, pygobject3, pygtk
-, gtk_doc, gtk2, python, pygtk3, pygobject, lua, libX11, libXext, libXrender, gobjectIntrospection
+, gtk_doc, gtk2, python, pygobject, lua, libX11, libXext, libXrender, gobjectIntrospection
 }:
 
 stdenv.mkDerivation rec {
