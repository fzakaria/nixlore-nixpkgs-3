From: "_1126" <mail@elfsechsundzwanzig.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] clutter-gtk-0.10.8: adjusted URL
Date: Wed, 02 Jul 2014 19:18:15 +0000
Message-ID: <3165.patch.61251f35618d@nixpkgs.nixlore.dev>
In-Reply-To: <3165@nixpkgs.nixlore.dev>
References: <3165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3165/commits/61251f35618dead8a12e7ba4f3638046bf8c1e96
X-GitHub-Login: christianlask
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/libraries/clutter-gtk/0.10.8.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/clutter-gtk/0.10.8.nix b/pkgs/development/libraries/clutter-gtk/0.10.8.nix
index 00a4edd2a988..6979940af684 100644
--- a/pkgs/development/libraries/clutter-gtk/0.10.8.nix
+++ b/pkgs/development/libraries/clutter-gtk/0.10.8.nix
@@ -4,8 +4,8 @@ stdenv.mkDerivation rec {
   name = "clutter-gtk-0.10.8";
 
   src = fetchurl {
-    url = "http://source.clutter-project.org/sources/clutter-gtk/0.10/${name}.tar.bz2";
-    sha256 = "0508x1jfnlq0zhgscysvfa7i7ljkzm23d2myikvdjwc8ar8zjrvq";
+    url = "mirror://gnome/sources/clutter-gtk/0.10/${name}.tar.bz2";
+    sha256 = "7867f951568871d9f68cbe8a3644fd53d2138f725b7ba61ffc0053eb64e8081";
   };
 
   propagatedBuildInputs = [ clutter gtk ];
