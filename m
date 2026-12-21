From: "Rafael Ieda" <git@ieda.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] game-music-emu: add iedame to maintainers
Date: Mon, 21 Dec 2026 14:59:37 +0000
Message-ID: <605573.patch.9d5f8e866314@nixpkgs.nixlore.dev>
In-Reply-To: <605573@nixpkgs.nixlore.dev>
References: <605573@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605573/commits/9d5f8e866314fc8931db08b259eabf648ff72c57
X-GitHub-Login: iedame
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Assisted-by: Claude Code (claude-opus-5-5)
---
 pkgs/by-name/ga/game-music-emu/package.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/by-name/ga/game-music-emu/package.nix b/pkgs/by-name/ga/game-music-emu/package.nix
index 28748a28791d..234ab41c9874 100644
--- a/pkgs/by-name/ga/game-music-emu/package.nix
+++ b/pkgs/by-name/ga/game-music-emu/package.nix
@@ -44,6 +44,6 @@ stdenv.mkDerivation (finalAttrs: {
     description = "Collection of video game music file emulators";
     license = lib.licenses.lgpl21Plus;
     platforms = lib.platforms.all;
-    maintainers = [ ];
+    maintainers = with lib.maintainers; [ iedame ];
   };
 })
