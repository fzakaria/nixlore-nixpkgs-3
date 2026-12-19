From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] sdl3-shadercross: 0-unstable-2026-12-02 -> 0-unstable-2026-12-18
Date: Sat, 19 Dec 2026 15:07:13 +0000
Message-ID: <604696.patch.93eb747dd6dd@nixpkgs.nixlore.dev>
In-Reply-To: <604696@nixpkgs.nixlore.dev>
References: <604696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604696/commits/93eb747dd6dda3cc394105e33010421bec8078f6
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sd/sdl3-shadercross/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sd/sdl3-shadercross/package.nix b/pkgs/by-name/sd/sdl3-shadercross/package.nix
index 9a1fd2150f16..924051b115c1 100644
--- a/pkgs/by-name/sd/sdl3-shadercross/package.nix
+++ b/pkgs/by-name/sd/sdl3-shadercross/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "sdl3-shadercross";
-  version = "0-unstable-2026-12-02";
+  version = "0-unstable-2026-12-18";
 
   outputs = [
     "out"
@@ -24,8 +24,8 @@ stdenv.mkDerivation (finalAttrs: {
   src = fetchFromGitHub {
     owner = "libsdl-org";
     repo = "SDL_shadercross";
-    rev = "44d743a8035bb1fb888ffd86c3b1ec30d4ddb2a6";
-    hash = "sha256-US4h/kiJNgV8t4O1NlGFRpiDISAEpwrCJr7GCFG/Bbg=";
+    rev = "45ffcfb83004651755c816c196666d0d7456ee63";
+    hash = "sha256-ru8se53xo6DBR/qUM9sOzjT5J8eZexBlR9OdwRdjvJM=";
   };
 
   strictDeps = true;
