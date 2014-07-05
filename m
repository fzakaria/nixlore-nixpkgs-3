From: "_1126" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] clutter-gtk-0.10.8: adjusted URL (and sha256 accordingly)
Date: Sat, 05 Jul 2014 10:10:37 +0000
Message-ID: <3184.patch.f18706920757@nixpkgs.nixlore.dev>
In-Reply-To: <3184@nixpkgs.nixlore.dev>
References: <3184@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3184/commits/f187069207577c05a559cfc175cb1350e99b1070
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/clutter-gtk/0.10.8.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/clutter-gtk/0.10.8.nix b/pkgs/development/libraries/clutter-gtk/0.10.8.nix
index 00a4edd2a988..e4f6f1a9116f 100644
--- a/pkgs/development/libraries/clutter-gtk/0.10.8.nix
+++ b/pkgs/development/libraries/clutter-gtk/0.10.8.nix
@@ -4,8 +4,8 @@ stdenv.mkDerivation rec {
   name = "clutter-gtk-0.10.8";
 
   src = fetchurl {
-    url = "http://source.clutter-project.org/sources/clutter-gtk/0.10/${name}.tar.bz2";
-    sha256 = "0508x1jfnlq0zhgscysvfa7i7ljkzm23d2myikvdjwc8ar8zjrvq";
+    src = "mirror://gnome/sources/clutter-gtk/0.10/${name}.tar.bz2";
+    sha256 = "7867f951568871d9f68cbe8a3644fd53d2138f725b7ba61ffc0053eb64e80814";
   };
 
   propagatedBuildInputs = [ clutter gtk ];
