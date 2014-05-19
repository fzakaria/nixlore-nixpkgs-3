From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 42/73] libgweather: add 3.12.2 version
Date: Mon, 19 May 2014 20:24:34 +0000
Message-ID: <2694.patch.7a4c6d1fa6c6@nixpkgs.nixlore.dev>
In-Reply-To: <2694@nixpkgs.nixlore.dev>
References: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694/commits/7a4c6d1fa6c691f351809766d117ceb065fe2525
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.12/core/libgweather/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.12/core/libgweather/default.nix b/pkgs/desktops/gnome-3/3.12/core/libgweather/default.nix
index c480a59e453e..8246a2183b7a 100644
--- a/pkgs/desktops/gnome-3/3.12/core/libgweather/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/core/libgweather/default.nix
@@ -2,11 +2,11 @@
 , pango, gdk_pixbuf, atk, tzdata }:
 
 stdenv.mkDerivation rec {
-  name = "libgweather-3.10.1";
+  name = "libgweather-3.12.2";
 
   src = fetchurl {
-    url = "mirror://gnome/sources/libgweather/3.10/${name}.tar.xz";
-    sha256 = "1iyg0l90m14iw0ksjbmrrhb5fqn0y7x5f726y56gxd4qcxgpi3mf";
+    url = "mirror://gnome/sources/libgweather/3.12/${name}.tar.xz";
+    sha256 = "54ef096350d7774ab1b3f23ed768246301cdcedfaa762a2c46920bf87fcc1c37";
   };
 
   makeFlags = "INTROSPECTION_GIRDIR=$(out)/share/gir-1.0/ INTROSPECTION_TYPELIBDIR=$(out)/lib/girepository-1.0";
