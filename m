From: "(cdep)illabout" <cdep.illabout@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] vte: Change comment to talk about vte-2.91.pc file instead of .gir file.
Date: Thu, 09 Aug 2018 03:03:46 +0000
Message-ID: <44803.patch.05c0c3f05c8b@nixpkgs.nixlore.dev>
In-Reply-To: <44803@nixpkgs.nixlore.dev>
References: <44803@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/44803/commits/05c0c3f05c8b784c0d09aeba22761cb4bd560349
X-GitHub-Login: cdepillabout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/core/vte/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/core/vte/default.nix b/pkgs/desktops/gnome-3/core/vte/default.nix
index f3ac7539a812..47a2c2f19d3b 100644
--- a/pkgs/desktops/gnome-3/core/vte/default.nix
+++ b/pkgs/desktops/gnome-3/core/vte/default.nix
@@ -20,7 +20,7 @@ stdenv.mkDerivation rec {
   buildInputs = [ gnome3.glib gnome3.gtk3 ncurses ];
 
   propagatedBuildInputs = [
-    # Needed because Vte-2.91.gir depends on Gtk-3.0.gir
+    # Required by vte-2.91.pc.
     gnome3.gtk3
     gnutls
     pcre2
