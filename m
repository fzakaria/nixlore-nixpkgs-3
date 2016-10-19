From: "Damien Cassou" <damien@cassou.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tracker: 1.8.0 -> 1.10.1
Date: Wed, 19 Oct 2016 19:33:14 +0000
Message-ID: <19702.patch.c16d57a18d0b@nixpkgs.nixlore.dev>
In-Reply-To: <19702@nixpkgs.nixlore.dev>
References: <19702@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19702/commits/c16d57a18d0bb99899284ffa1316c87a7c01ae4e
X-GitHub-Login: DamienCassou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.20/core/tracker/src.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.20/core/tracker/src.nix b/pkgs/desktops/gnome-3/3.20/core/tracker/src.nix
index 0ac540f42494..dae2459233ae 100644
--- a/pkgs/desktops/gnome-3/3.20/core/tracker/src.nix
+++ b/pkgs/desktops/gnome-3/3.20/core/tracker/src.nix
@@ -1,11 +1,11 @@
 fetchurl: rec {
-  major = "1.8";
-  minor = "0";
+  major = "1.10";
+  minor = "1";
   name = "tracker-${major}.${minor}";
 
   src = fetchurl {
     url = "mirror://gnome/sources/tracker/${major}/${name}.tar.xz";
-    sha256 = "0zchaahk4w7dwanqk1vx0qgnyrlzlp81krwawfx3mv5zffik27x1";
+    sha256 = "14a13wbsx2ragscdwb47df4cr0sn42sl1pfwvlrndggbm367isk7";
   };
 
 }
