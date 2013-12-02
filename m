From: "Roelof Wobben" <rwobben@hotmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] changed wrong name in all-packages
Date: Mon, 02 Dec 2013 12:31:32 +0000
Message-ID: <1316.patch.a12367d991f7@nixpkgs.nixlore.dev>
In-Reply-To: <1316@nixpkgs.nixlore.dev>
References: <1316@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/1316/commits/a12367d991f7d04af743a92b216c281d9fafa383
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/top-level/all-packages.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
index 31d4426ba668..9237f1736a82 100644
--- a/pkgs/top-level/all-packages.nix
+++ b/pkgs/top-level/all-packages.nix
@@ -9577,7 +9577,7 @@ let
   ### DESKTOP ENVIRONMENTS
   
    cinnamon = recurseIntoAttrs {
-    cjs = callPackage ../desktops/cinnamon/cinnamon-translations.nix { };
+    cinnamon-translations  = callPackage ../desktops/cinnamon/cinnamon-translations.nix { };
     }; 
 
   enlightenment = callPackage ../desktops/enlightenment { };
