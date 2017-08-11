From: "Franz Pletz" <fpletz@fnordicwalking.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] moon-buggy: cleanup
Date: Fri, 11 Aug 2017 16:13:46 +0000
Message-ID: <28165.patch.7350bc481217@nixpkgs.nixlore.dev>
In-Reply-To: <28165@nixpkgs.nixlore.dev>
References: <28165@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/28165/commits/7350bc4812177777bfcd39509d8b93e980e889bf
X-GitHub-Login: rybern
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/games/moon-buggy/default.nix | 5 +++--
 1 file changed, 3 insertions(+), 2 deletions(-)

diff --git a/pkgs/games/moon-buggy/default.nix b/pkgs/games/moon-buggy/default.nix
index 4e6ae52f09c6..8ea8dfccb166 100644
--- a/pkgs/games/moon-buggy/default.nix
+++ b/pkgs/games/moon-buggy/default.nix
@@ -1,4 +1,5 @@
 {stdenv, fetchurl, ncurses}:
+
 stdenv.mkDerivation rec {
   baseName = "moon-buggy";
   version = "1.0.51";
@@ -9,8 +10,8 @@ stdenv.mkDerivation rec {
   ];
 
   src = fetchurl {
-    url = "http://m.seehuhn.de/programs/moon-buggy-1.0.51.tar.gz";
-    sha256 = "352dc16ccae4c66f1e87ab071e6a4ebeb94ff4e4f744ce1b12a769d02fe5d23f";
+    url = "http://m.seehuhn.de/programs/${name}.tar.gz";
+    sha256 = "0gyjwlpx0sd728dwwi7pwks4zfdy9rm1w1xbhwg6zip4r9nc2b9m";
   };
 
   meta = {
