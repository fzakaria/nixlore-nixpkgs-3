From: "worldofpeace" <worldofpeace@protonmail.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] nixos/xfce4-14: add gnome-themes-extra
Date: Thu, 19 Sep 2019 17:28:13 +0000
Message-ID: <69109.patch.066760240ee8@nixpkgs.nixlore.dev>
In-Reply-To: <69109@nixpkgs.nixlore.dev>
References: <69109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/69109/commits/066760240ee847fd141dc78c5a73842d48c5553c
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit f85e126f8ce44e8be17807305422f8cba2991ede)
---
 nixos/modules/services/x11/desktop-managers/xfce4-14.nix | 1 +
 1 file changed, 1 insertion(+)

diff --git a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
index ae7ee322c643..ca51df88eef3 100644
--- a/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
+++ b/nixos/modules/services/x11/desktop-managers/xfce4-14.nix
@@ -53,6 +53,7 @@ in
       glib # for gsettings
       gtk3.out # gtk-update-icon-cache
 
+      gnome3.gnome-themes-extra
       gnome3.adwaita-icon-theme
       hicolor-icon-theme
       tango-icon-theme
