From: "Doron Behar" <doron.behar@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] solidcraft: add doronbehar to maintainers
Date: Sun, 20 Dec 2026 08:36:30 +0000
Message-ID: <604980.patch.961c8a7c5e5b@nixpkgs.nixlore.dev>
In-Reply-To: <604980@nixpkgs.nixlore.dev>
References: <604980@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604980/commits/961c8a7c5e5b5c9eaefe92dc173847b96dd7e35e
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261220083630.S5020YNz9yMpIaDVxlODQbkaM5D6TMihbj-PUXnZfrY@z>

---
 pkgs/by-name/so/solidcraft/package.nix | 5 ++++-
 1 file changed, 4 insertions(+), 1 deletion(-)

diff --git a/pkgs/by-name/so/solidcraft/package.nix b/pkgs/by-name/so/solidcraft/package.nix
index 770344a45353..d01eabc1f6c6 100644
--- a/pkgs/by-name/so/solidcraft/package.nix
+++ b/pkgs/by-name/so/solidcraft/package.nix
@@ -111,7 +111,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
       asl20
     ];
     mainProgram = "solidcraft";
-    maintainers = with lib.maintainers; [ cakeforcat ];
+    maintainers = with lib.maintainers; [
+      cakeforcat
+      doronbehar
+    ];
     platforms = lib.platforms.unix;
   };
 
