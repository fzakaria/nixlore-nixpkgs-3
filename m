From: "Eduard Carreras" <ecarreras@gisce.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/11] Drop eelco as a maintaner due copy&paste
Date: Fri, 12 Oct 2012 07:57:57 +0000
Message-ID: <150.patch.759f17d7d007@nixpkgs.nixlore.dev>
In-Reply-To: <150@nixpkgs.nixlore.dev>
References: <150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150/commits/759f17d7d007fd63f0e4aaa74aef25f151b9de76
X-GitHub-Login: ecarreras
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/xfce-4.8/art/xfce4-themes.nix | 1 -
 1 file changed, 1 deletion(-)

diff --git a/pkgs/desktops/xfce-4.8/art/xfce4-themes.nix b/pkgs/desktops/xfce-4.8/art/xfce4-themes.nix
index b173d33780df..b462b3ccd7b6 100644
--- a/pkgs/desktops/xfce-4.8/art/xfce4-themes.nix
+++ b/pkgs/desktops/xfce-4.8/art/xfce4-themes.nix
@@ -14,6 +14,5 @@ stdenv.mkDerivation rec {
     homepage = http://www.xfce.org/;
     description = "Themes for Xfce";
     platforms = stdenv.lib.platforms.linux;
-    maintainers = [ stdenv.lib.maintainers.eelco ];
   };
 }
