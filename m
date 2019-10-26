From: "rardiol" <ricardo.ardissone@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] keeperrl: quotes on homepage
Date: Sat, 26 Oct 2019 21:24:48 +0000
Message-ID: <72051.patch.df339586450c@nixpkgs.nixlore.dev>
In-Reply-To: <72051@nixpkgs.nixlore.dev>
References: <72051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/72051/commits/df339586450c4d19fc0cd15a928b6ad350383a1b
X-GitHub-Login: rardiol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Co-Authored-By: Marek Mahut <marek.mahut@gmail.com>
---
 pkgs/games/keeperrl/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/games/keeperrl/default.nix b/pkgs/games/keeperrl/default.nix
index 2f5e802b913d..9b1f80b843dd 100644
--- a/pkgs/games/keeperrl/default.nix
+++ b/pkgs/games/keeperrl/default.nix
@@ -47,7 +47,7 @@ stdenv.mkDerivation rec {
   '';
 
   meta = with stdenv.lib; {
-    homepage = http://keeperrl.com/;
+    homepage = "http://keeperrl.com/";
     description = "Ambitious dungeon builder with roguelike elements";
     maintainers = with maintainers; [ rardiol ];
     license = licenses.gpl2;
