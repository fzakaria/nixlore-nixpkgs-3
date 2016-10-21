From: "Graham Christensen" <graham@grahamc.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] spice-gtk: 0.29 -> 0.32
Date: Fri, 21 Oct 2016 04:26:17 +0000
Message-ID: <19744.patch.87081caaf94b@nixpkgs.nixlore.dev>
In-Reply-To: <19744@nixpkgs.nixlore.dev>
References: <19744@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/19744/commits/87081caaf94b234e02a6c425ee077cac077af502
X-GitHub-Login: groxxda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: Alexander Ried <ried@mytum.de>
---
 pkgs/desktops/gnome-3/3.22/default.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/desktops/gnome-3/3.22/default.nix b/pkgs/desktops/gnome-3/3.22/default.nix
index 926694f48d40..6c0c52e24641 100644
--- a/pkgs/desktops/gnome-3/3.22/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/default.nix
@@ -262,9 +262,7 @@ let
 
   glade = callPackage ./apps/glade { };
 
-  gnome-boxes = callPackage ./apps/gnome-boxes {
-    spice_gtk = pkgs.spice_gtk.override { enableGTK3 = true; };
-  };
+  gnome-boxes = callPackage ./apps/gnome-boxes { };
 
   gnome-calendar = callPackage ./apps/gnome-calendar { };
 
