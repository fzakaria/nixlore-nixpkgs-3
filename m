From: "Max" <max@privatevoid.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] nh: adopt by manic-systems team
Date: Thu, 31 Dec 2026 15:01:22 +0000
Message-ID: <609856.patch.041619754495@nixpkgs.nixlore.dev>
In-Reply-To: <609856@nixpkgs.nixlore.dev>
References: <609856@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609856/commits/041619754495d25b9b470935883880a400f199d3
X-GitHub-Login: max-privatevoid
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/nh/nh/package.nix | 3 +--
 1 file changed, 1 insertion(+), 2 deletions(-)

diff --git a/pkgs/by-name/nh/nh/package.nix b/pkgs/by-name/nh/nh/package.nix
index e2ba329c44f6..d23b607d4411 100644
--- a/pkgs/by-name/nh/nh/package.nix
+++ b/pkgs/by-name/nh/nh/package.nix
@@ -128,12 +128,11 @@ rustPlatform.buildRustPackage (finalAttrs: {
     license = lib.licenses.eupl12;
     mainProgram = "nh";
     maintainers = with lib.maintainers; [
-      NotAShelf
       mdaniels5757
       viperML
       midischwarz12
-      faukah
       qweered
     ];
+    teams = [ lib.teams.manic-systems ];
   };
 })
