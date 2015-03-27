From: "koral" <koral@mailoo.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] zenity: 3.12.1 -> 3.14.0
Date: Fri, 27 Mar 2015 10:39:24 +0000
Message-ID: <7024.patch.7ebe5872b5ec@nixpkgs.nixlore.dev>
In-Reply-To: <7024@nixpkgs.nixlore.dev>
References: <7024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7024/commits/7ebe5872b5ec7338d6980594db0dfd8bd1466510
X-GitHub-Login: k0ral
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.12/core/zenity/default.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.12/core/zenity/default.nix b/pkgs/desktops/gnome-3/3.12/core/zenity/default.nix
index ca20bbc785de..c4c6f2d8d0c9 100644
--- a/pkgs/desktops/gnome-3/3.12/core/zenity/default.nix
+++ b/pkgs/desktops/gnome-3/3.12/core/zenity/default.nix
@@ -3,14 +3,14 @@
 
 stdenv.mkDerivation rec {
 
-  versionMajor = "3.12";
-  versionMinor = "1";
+  versionMajor = "3.14";
+  versionMinor = "0";
 
   name = "zenity-${versionMajor}.${versionMinor}";
 
   src = fetchurl {
     url = "mirror://gnome/sources/zenity/${versionMajor}/${name}.tar.xz";
-    sha256 = "a59705cdd1ea5318fdae3075c1cedcbead479230e9bead204391566d973dae11";
+    sha256 = "0bw95d6ns67h0mw90qcbhxvhbglbpgd66vinvha7gwba8mnfqmvb";
   };
 
   buildInputs = [ gnome3.gtk libxml2 libxslt libX11 itstool ];
