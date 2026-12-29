From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl_gamecontrollerdb: 0-unstable-2026-12-17 -> 0-unstable-2026-12-27
Date: Tue, 29 Dec 2026 17:21:37 +0000
Message-ID: <609026.patch.d9bb157fa488@nixpkgs.nixlore.dev>
In-Reply-To: <609026@nixpkgs.nixlore.dev>
References: <609026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609026/commits/d9bb157fa488512c4bb21d22c303f1ce6fc6cd94
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
index f8a1d358980f..acfaff314662 100644
--- a/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
+++ b/pkgs/by-name/sd/sdl_gamecontrollerdb/package.nix
@@ -7,13 +7,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "sdl_gamecontrollerdb";
-  version = "0-unstable-2026-12-17";
+  version = "0-unstable-2026-12-27";
 
   src = fetchFromGitHub {
     owner = "mdqinc";
     repo = "SDL_GameControllerDB";
-    rev = "dd8ed64a6252b18e59a9a5366a3f7abf9a122d1d";
-    hash = "sha256-Blzyq7XzVG3PykHfzD4JeA+jkMEzl4SbsC7QZvqmxQs=";
+    rev = "ad9777100860e892d4970b7061e0efddd08f9f8a";
+    hash = "sha256-7AssxtoyrhHE9Kt2sbIEu7VAV0RexVlL+6aIVd25zKY=";
   };
 
   dontBuild = true;
