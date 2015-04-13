From: "Luca Bruno" <lucabru@src.gnome.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/45] gpaste: fix hash for 3.16
Date: Mon, 13 Apr 2015 09:08:13 +0000
Message-ID: <7357.patch.596afc8ff577@nixpkgs.nixlore.dev>
In-Reply-To: <7357@nixpkgs.nixlore.dev>
References: <7357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7357/commits/596afc8ff57720c6e6bdecece340530030ac8c2a
X-GitHub-Login: lucabrunox
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.16/misc/gpaste/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.16/misc/gpaste/default.nix b/pkgs/desktops/gnome-3/3.16/misc/gpaste/default.nix
index d0400e7b1bb8..a008123a8d3a 100644
--- a/pkgs/desktops/gnome-3/3.16/misc/gpaste/default.nix
+++ b/pkgs/desktops/gnome-3/3.16/misc/gpaste/default.nix
@@ -7,7 +7,7 @@ stdenv.mkDerivation rec {
 
   src = fetchurl {
     url = "https://github.com/Keruspe/GPaste/archive/v${version}.tar.gz";
-    sha256 = "1gfvw8n9ihi4wk90hcv8qp526zhlhmkbvgmdi1gwavvmxix59mjm";
+    sha256 = "1dj5pv87j9s32f778i5bdlmrg60i9cyh4411a66kxbqyfdrq7ys0";
   };
 
   buildInputs = [ intltool autoreconfHook pkgconfig vala glib
