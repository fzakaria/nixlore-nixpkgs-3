From: "Eric Sagnes" <eric.sagnes@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-3: remove ibus from corePackages
Date: Fri, 05 Aug 2016 11:17:46 +0000
Message-ID: <17532.patch.593322fa1d21@nixpkgs.nixlore.dev>
In-Reply-To: <17532@nixpkgs.nixlore.dev>
References: <17532@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/17532/commits/593322fa1d2141be5f97d28711b8ba62e7b30299
X-GitHub-Login: ericsagnes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.20/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.20/default.nix b/pkgs/desktops/gnome-3/3.20/default.nix
index 6e7b16e77333..5f5434f92131 100644
--- a/pkgs/desktops/gnome-3/3.20/default.nix
+++ b/pkgs/desktops/gnome-3/3.20/default.nix
@@ -17,7 +17,7 @@ let
   maintainers = with pkgs.lib.maintainers; [ lethalman jgeerds DamienCassou ];
 
   corePackages = with gnome3; [
-    pkgs.desktop_file_utils pkgs.ibus
+    pkgs.desktop_file_utils
     pkgs.shared_mime_info # for update-mime-database
     glib # for gsettings
     gtk3 # for gtk-update-icon-cache
