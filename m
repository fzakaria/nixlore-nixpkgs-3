From: "Simon Lackerbauer" <simon@lackerbauer.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/5] lbreakout2: init at 2.6.5
Date: Fri, 09 Jun 2017 08:00:17 +0000
Message-ID: <26483.patch.7d87d234d390@nixpkgs.nixlore.dev>
In-Reply-To: <26483@nixpkgs.nixlore.dev>
References: <26483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/26483/commits/7d87d234d390ef2c90027f01fe89a77ce66cf02f
X-GitHub-Login: ciil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/lbreakout2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/lbreakout2/default.nix b/pkgs/games/lbreakout2/default.nix
index e2994d89e355..363b133243bc 100644
--- a/pkgs/games/lbreakout2/default.nix
+++ b/pkgs/games/lbreakout2/default.nix
@@ -13,7 +13,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
     description = "Breakout clone from the LGames series";
     homepage = http://lgames.sourceforge.net/LBreakout2/;
-    license = licenses.gpl;
+    license = licenses.gpl2;
     maintainers = [ maintainers.ciil ];
     platforms = platforms.linux;
   };
