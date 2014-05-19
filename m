From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 43/73] geocode-glib: add 3.12.2 version
Date: Mon, 19 May 2014 20:24:35 +0000
Message-ID: <2694.patch.d29c41e692c6@nixpkgs.nixlore.dev>
In-Reply-To: <2694@nixpkgs.nixlore.dev>
References: <2694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/2694/commits/d29c41e692c678aefc2cdc80b21718a002ac704c
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.12/core/geocode-glib/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.12/core/geocode-glib/default.nix b/pkgs/desktops/gnome-3/3.12/core/geocode-glib/default.nix
index d3b21bef167a..6a461e3bde6e 100644
--- a/pkgs/desktops/gnome-3/3.12/core/geocode-glib/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/core/geocode-glib/default.nix
@@ -2,12 +2,12 @@
 
 
 stdenv.mkDerivation rec {
-  name = "geocode-glib-3.10.0";
+  name = "geocode-glib-3.12.2";
 
 
   src = fetchurl {
-    url = "mirror://gnome/sources/geocode-glib/3.10/${name}.tar.xz";
-    sha256 = "0dx6v9n4dsskcy6630s77cyb32xlykdall0d555976warycc3v8a";
+    url = "mirror://gnome/sources/geocode-glib/3.12/${name}.tar.xz";
+    sha256 = "5ca581a927cac3025adc2afadfdaf9a493ca887537a548aa47296bc77bcfa49e";
   };
 
   buildInputs = with gnome3;
