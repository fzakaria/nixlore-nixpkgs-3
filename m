From: "xd1le" <elisp.vim@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] guile-sdl2: use the proper homepage URL
Date: Thu, 28 Sep 2017 05:01:49 +0000
Message-ID: <29887.patch.1c818af667cc@nixpkgs.nixlore.dev>
In-Reply-To: <29887@nixpkgs.nixlore.dev>
References: <29887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/29887/commits/1c818af667cc67f01acea09cb1b1a7bc1b8a7691
X-GitHub-Login: vyp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/guile-modules/guile-sdl2/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/guile-modules/guile-sdl2/default.nix b/pkgs/development/guile-modules/guile-sdl2/default.nix
index d7d4658f7a77..412440a4a224 100644
--- a/pkgs/development/guile-modules/guile-sdl2/default.nix
+++ b/pkgs/development/guile-modules/guile-sdl2/default.nix
@@ -35,7 +35,7 @@ in stdenv.mkDerivation {
 
   meta = with stdenv.lib; {
     description = "Bindings to SDL2 for GNU Guile";
-    homepage = "https://git.dthompson.us/guile-sdl2.git";
+    homepage = "https://dthompson.us/projects/guile-sdl2.html";
     license = licenses.gpl3;
     maintainers = with maintainers; [ seppeljordan vyp ];
     platforms = platforms.all;
