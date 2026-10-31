From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/36] ski: 0.8.0 -> 0.8.1
Date: Sat, 31 Oct 2026 20:47:20 +0000
Message-ID: <581531.patch.e520c64ccac5@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/e520c64ccac5f7ffe6d9290e68bc8affbe467585
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 5b7fbb75cafd..c1a118230d21 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -50,7 +50,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.8.0";
+  version = "0.8.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -59,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wL6sZQmWbhitGQl6ZL22GC7VKG1UynJ2i5oX+my0doQ=";
+    hash = "sha256-UrMMEuTC1l3WgvotCnKCjYlH+aZqbfO0BoyFr77fcho=";
   };
 
-  cargoHash = "sha256-Cthz4574y3XVFgY4wj4je38WBo2EauJAaEcy3UXj9LY=";
+  cargoHash = "sha256-GcJhWj7Z3KNEXq/RelmUFfCH47ULsTS0HvZ22+xP3pA=";
 
   nativeBuildInputs = [
     pkg-config
