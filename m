From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: 0-unstable-2026-12-03 -> 0-unstable-2026-12-17
Date: Thu, 17 Dec 2026 10:06:55 +0000
Message-ID: <603618.patch.1b6aea784587@nixpkgs.nixlore.dev>
In-Reply-To: <603618@nixpkgs.nixlore.dev>
References: <603618@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603618/commits/1b6aea784587ae3346a027acd809c663671efb63
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
index fabad6a71a30..f8a1d358980f 100644
--- a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sdl_gamecontrollerdb";
-  version = "0-unstable-2026-12-03";
+  version = "0-unstable-2026-12-17";
 
   src = fetchFromGitHub {
     owner = "mdqinc";
     repo = "SDL_GameControllerDB";
-    rev = "7593c5fe37f730b9a0dba7f60e1cb2d22ee6e4de";
-    hash = "sha256-D9AS/pKpX8J+TN8GIpsGql3TL0chJqDSwg2yvQhaaXc=";
+    rev = "dd8ed64a6252b18e59a9a5366a3f7abf9a122d1d";
+    hash = "sha256-Blzyq7XzVG3PykHfzD4JeA+jkMEzl4SbsC7QZvqmxQs=";
   };
 
   dontBuild = true;
