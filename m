From: "Ryan Mulligan" <ryan@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] Update pkgs/applications/audio/parlatype/default.nix
Date: Wed, 13 Mar 2019 17:24:46 +0000
Message-ID: <57593.patch.eda06294c432@nixpkgs.nixlore.dev>
In-Reply-To: <57593@nixpkgs.nixlore.dev>
References: <57593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57593/commits/eda06294c4325944b47b434631c6ad43dfe719bc
X-GitHub-Login: melchips
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing version from package name.

Co-Authored-By: melchips <melchips@users.noreply.github.com>
---
 pkgs/applications/audio/parlatype/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/applications/audio/parlatype/default.nix b/pkgs/applications/audio/parlatype/default.nix
index 0293c763474b..19de1275efc8 100644
--- a/pkgs/applications/audio/parlatype/default.nix
+++ b/pkgs/applications/audio/parlatype/default.nix
@@ -1,7 +1,7 @@
 { stdenv, fetchFromGitHub, pkgconfig, meson, gnome3, at-spi2-core, dbus, gst_all_1, sphinxbase, pocketsphinx, ninja, gettext, appstream-glib, python3, glib, gobject-introspection, gsettings-desktop-schemas, itstool, wrapGAppsHook, makeWrapper, hicolor-icon-theme }:
 
 stdenv.mkDerivation rec {
-  name = "parlatype-${version}";
+  pname = "parlatype";
   version = "v1.6-beta";
 
   src = fetchFromGitHub {
