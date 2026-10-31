From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/28] ski: 0.7.7 -> 0.7.8
Date: Sat, 31 Oct 2026 20:47:08 +0000
Message-ID: <581531.patch.5e7378187722@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/5e7378187722d745db65804e96ed0a672614814c
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204708.0JRwxP7bZTp91OTQ9ILoSdz7_oHl1xleB1Fik5HPSas@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index c304d5c00aa8..ccb88c7b4828 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.7";
+  version = "0.7.8";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FEs6RbYTu2Ma0eg8Txzf1KiX7vfqu9+t764VMn+lutc=";
+    hash = "sha256-+/ZGfUen35SmAKZEOl6tCvIUfzXS6+9v0GhLqGb93P8=";
   };
 
-  cargoHash = "sha256-hOodOZnTnxkap6Dt6cmw02DswvmF8DN55u56SpbBDaI=";
+  cargoHash = "sha256-Pw2aOAKaJHLP67Jgqt70Cgw4Bac8DRTNYJAMyCvS7wY=";
 
   nativeBuildInputs = [
     pkg-config
