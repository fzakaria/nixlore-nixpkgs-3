From: "Linus Heckemann" <git@sphalerite.org>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] vdrift: add self to maintainers
Date: Tue, 26 Dec 2017 10:16:59 +0000
Message-ID: <33070.patch.607f36fd8923@nixpkgs.nixlore.dev>
In-Reply-To: <33070@nixpkgs.nixlore.dev>
References: <33070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/33070/commits/607f36fd8923ca5d12dbabf561939037369637b7
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vdrift/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/vdrift/default.nix b/pkgs/games/vdrift/default.nix
index 0170912dbaf0..92b823eee332 100644
--- a/pkgs/games/vdrift/default.nix
+++ b/pkgs/games/vdrift/default.nix
@@ -34,7 +34,7 @@ stdenv.mkDerivation rec {
     description = "Car racing game";
     homepage = http://vdrift.net/;
     license = stdenv.lib.licenses.gpl2Plus;
-    maintainers = with stdenv.lib.maintainers; [viric];
+    maintainers = with stdenv.lib.maintainers; [viric lheckemann];
     platforms = stdenv.lib.platforms.linux;
     hydraPlatforms = [];
   };
