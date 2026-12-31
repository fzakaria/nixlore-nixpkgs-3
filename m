From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] rom: adopt by manic-systems team
Date: Thu, 31 Dec 2026 15:01:18 +0000
Message-ID: <609856.patch.354d817d5b96@nixpkgs.nixlore.dev>
In-Reply-To: <609856@nixpkgs.nixlore.dev>
References: <609856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609856/commits/354d817d5b96e4665740bc9e7e178881e55186db
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261231150118.ginnWabgZLvry2XY1-94tiQnIbApZK4oSaDuXwfxlAY@z>

---
 pkgs/by-name/ro/rom/package.nix | 4 +---
 1 file changed, 1 insertion(+), 3 deletions(-)

diff --git a/pkgs/by-name/ro/rom/package.nix b/pkgs/by-name/ro/rom/package.nix
index e6ac4a66549c..55a80c485df1 100644
--- a/pkgs/by-name/ro/rom/package.nix
+++ b/pkgs/by-name/ro/rom/package.nix
@@ -29,11 +29,9 @@ rustPlatform.buildRustPackage (finalAttrs: {
     changelog = "https://github.com/manic-systems/rom/releases/tag/${finalAttrs.src.tag}";
     license = lib.licenses.eupl12;
     maintainers = with lib.maintainers; [
-      faukah
-      amaanq
-      NotAShelf
       qweered
     ];
+    teams = [ lib.teams.manic-systems ];
     mainProgram = "rom";
   };
 })
