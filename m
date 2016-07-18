From: "Alexey Shmalko" <rasen.dubi@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-software: propogated -> propagated
Date: Mon, 18 Jul 2016 22:12:17 +0000
Message-ID: <17086.patch.a9acb22e5d7c@nixpkgs.nixlore.dev>
In-Reply-To: <17086@nixpkgs.nixlore.dev>
References: <17086@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17086/commits/a9acb22e5d7cb63220c02e5aabe09ea9c1c51b9c
X-GitHub-Login: rasendubi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.18/misc/gnome-software/default.nix | 2 +-
 pkgs/desktops/gnome-3/3.20/core/gnome-software/default.nix | 2 +-
 2 files changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.18/misc/gnome-software/default.nix b/pkgs/desktops/gnome-3/3.18/misc/gnome-software/default.nix
index 424f6a4f541c..51efc0446ef9 100644
--- a/pkgs/desktops/gnome-3/3.18/misc/gnome-software/default.nix
+++ b/pkgs/desktops/gnome-3/3.18/misc/gnome-software/default.nix
@@ -14,7 +14,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gnome3.gtk packagekit appstream-glib libsoup
                   gnome3.gsettings_desktop_schemas gnome3.gnome_desktop
                   polkit attr acl libyaml ];
-  propogatedBuildInputs = [ isocodes ];
+  propagatedBuildInputs = [ isocodes ];
 
   postInstall = ''
     mkdir -p $out/share/xml/
diff --git a/pkgs/desktops/gnome-3/3.20/core/gnome-software/default.nix b/pkgs/desktops/gnome-3/3.20/core/gnome-software/default.nix
index e05a28fcd8df..7c258e9cf211 100644
--- a/pkgs/desktops/gnome-3/3.20/core/gnome-software/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/gnome-software/default.nix
@@ -10,7 +10,7 @@ stdenv.mkDerivation rec {
                   gnome3.gsettings_desktop_schemas gnome3.gnome_desktop
 		  gtkspell3 json_glib
                   polkit attr acl libyaml ];
-  propogatedBuildInputs = [ isocodes ];
+  propagatedBuildInputs = [ isocodes ];
 
   postInstall = ''
     mkdir -p $out/share/xml/
