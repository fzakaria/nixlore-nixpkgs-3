From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] guile-sdl2: add vyp as maintainer
Date: Thu, 28 Sep 2017 05:01:48 +0000
Message-ID: <29887.patch.2327fa6996cc@nixpkgs.nixlore.dev>
In-Reply-To: <29887@nixpkgs.nixlore.dev>
References: <29887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29887/commits/2327fa6996cc1139fc3db0b26edefa652252f213
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-sdl2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/guile-modules/guile-sdl2/default.nix b/pkgs/development/guile-modules/guile-sdl2/default.nix
index bbbd8fa83298..d7d4658f7a77 100644
--- a/pkgs/development/guile-modules/guile-sdl2/default.nix
+++ b/pkgs/development/guile-modules/guile-sdl2/default.nix
@@ -37,7 +37,7 @@ in stdenv.mkDerivation {
     description = "Bindings to SDL2 for GNU Guile";
     homepage = "https://git.dthompson.us/guile-sdl2.git";
     license = licenses.gpl3;
-    maintainers = with maintainers; [ seppeljordan ];
+    maintainers = with maintainers; [ seppeljordan vyp ];
     platforms = platforms.all;
   };
 }
