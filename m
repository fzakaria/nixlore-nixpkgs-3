From: "David McFarland" <corngood@corngood.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] godotPackages_4: 4.7 -> 4.8
Date: Thu, 17 Dec 2026 15:16:45 +0000
Message-ID: <603812.patch.51d5b0718691@nixpkgs.nixlore.dev>
In-Reply-To: <603812@nixpkgs.nixlore.dev>
References: <603812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603812/commits/51d5b07186919b10cce540d31ef5501049e10b1c
X-GitHub-Login: corngood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/tools/godot/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/tools/godot/default.nix b/pkgs/development/tools/godot/default.nix
index 2173a9ca0fdb..2f44f9919265 100644
--- a/pkgs/development/tools/godot/default.nix
+++ b/pkgs/development/tools/godot/default.nix
@@ -63,7 +63,7 @@ rec {
   godotPackages_4_6 = mkGodotPackages "4.6";
   godotPackages_4_7 = mkGodotPackages "4.7";
   godotPackages_4_8 = mkGodotPackages "4.8";
-  godotPackages_4 = godotPackages_4_7;
+  godotPackages_4 = godotPackages_4_8;
   godotPackages = godotPackages_4;
 
   godot_4_3 = godotPackages_4_3.godot;
