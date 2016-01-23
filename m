From: "Tomas Vestelind" <tomas.vestelind@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] license lgpg21 -> lgpl21
Date: Sat, 23 Jan 2016 01:48:55 +0000
Message-ID: <12562.patch.2eab353a4a8d@nixpkgs.nixlore.dev>
In-Reply-To: <12562@nixpkgs.nixlore.dev>
References: <12562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12562/commits/2eab353a4a8dca888b21c2feef28a514eecc365f
X-GitHub-Login: tvestelind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vassal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/vassal/default.nix b/pkgs/games/vassal/default.nix
index bbdd11d8587f..c39d06408ae5 100644
--- a/pkgs/games/vassal/default.nix
+++ b/pkgs/games/vassal/default.nix
@@ -28,7 +28,7 @@ stdenv.mkDerivation rec {
   meta = with stdenv.lib; {
       description = "A free, open-source boardgame engine.";
       homepage = http://www.vassalengine.org/;
-      license = licenses.lgpg21;
+      license = licenses.lgpl21;
       maintainers = with maintainers; [ tvestelind ];
       platforms = platforms.linux;
   };
