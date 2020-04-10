From: "Mitsuhiro Nakamura" <m.nacamura@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 12/14] cataclysmDDA: update mods
Date: Fri, 10 Apr 2020 02:45:50 +0000
Message-ID: <84873.patch.cf0e2d51ac42@nixpkgs.nixlore.dev>
In-Reply-To: <84873@nixpkgs.nixlore.dev>
References: <84873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84873/commits/cf0e2d51ac42452c55e288efc846e51eeae22323
X-GitHub-Login: mnacamura
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix    | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix b/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
index 4b115636d5f7..7a58cea82081 100644
--- a/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
+++ b/pkgs/games/cataclysm-dda/pkgs/tilesets/UndeadPeople/default.nix
@@ -2,13 +2,13 @@
 
 buildTileSet {
   modName = "UndeadPeople";
-  version = "2020-04-07";
+  version = "2020-07-08";
 
   src = fetchFromGitHub {
     owner = "SomeDeadGuy";
     repo = "UndeadPeopleTileset";
-    rev = "6686230b35b712612b3c7573349740b6f7968ff9";
-    sha256 = "02higdazd7v2gci5lr8r7fhc6yr2az6gbvksgz0lrgh1wg8xgqgs";
+    rev = "f7f13b850fafe2261deee051f45d9c611a661534";
+    sha256 = "0r06srjr7rq51jk9yfyxz80nfgb98mkn86cbcjfxpibgbqvcp0zm";
   };
 
   modRoot = "MSX++UnDeadPeopleEdition";
