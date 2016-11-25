From: "Robert Roth" <robert.roth.off@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gnome-mines:update license to GPLv3
Date: Fri, 25 Nov 2016 07:50:13 +0000
Message-ID: <20707.patch.4642c338e1dd@nixpkgs.nixlore.dev>
In-Reply-To: <20707@nixpkgs.nixlore.dev>
References: <20707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20707/commits/4642c338e1dd2bf5727a1fdfb1b78e10cb98fcdb
X-GitHub-Login: evfool
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/desktops/gnome-3/3.22/games/gnome-mines/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/desktops/gnome-3/3.22/games/gnome-mines/default.nix b/pkgs/desktops/gnome-3/3.22/games/gnome-mines/default.nix
index 0b670ec9f65b..c55650e705a9 100644
--- a/pkgs/desktops/gnome-3/3.22/games/gnome-mines/default.nix
+++ b/pkgs/desktops/gnome-3/3.22/games/gnome-mines/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
     homepage = https://wiki.gnome.org/Apps/Mines;
     description = "Clear hidden mines from a minefield";
     maintainers = gnome3.maintainers;
-    license = licenses.gpl2;
+    license = licenses.gpl3;
     platforms = platforms.linux;
   };
 }
