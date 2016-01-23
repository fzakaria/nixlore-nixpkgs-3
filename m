From: "Tomas Vestelind" <tomas.vestelind@stormshield.eu>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/4] remove period from description
Date: Sat, 23 Jan 2016 01:48:57 +0000
Message-ID: <12562.patch.42627b7d5965@nixpkgs.nixlore.dev>
In-Reply-To: <12562@nixpkgs.nixlore.dev>
References: <12562@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12562/commits/42627b7d5965d65fe0be0edfe841602ee492bc3d
X-GitHub-Login: tvestelind
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/vassal/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/vassal/default.nix b/pkgs/games/vassal/default.nix
index c39d06408ae5..319453c80194 100644
--- a/pkgs/games/vassal/default.nix
+++ b/pkgs/games/vassal/default.nix
@@ -26,7 +26,7 @@ stdenv.mkDerivation rec {
   forceShare = [ "man" "info" ];
 
   meta = with stdenv.lib; {
-      description = "A free, open-source boardgame engine.";
+      description = "A free, open-source boardgame engine";
       homepage = http://www.vassalengine.org/;
       license = licenses.lgpl21;
       maintainers = with maintainers; [ tvestelind ];
