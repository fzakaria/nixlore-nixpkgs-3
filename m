From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/28] ski: 0.7.8 -> 0.7.9
Date: Sat, 31 Oct 2026 20:47:09 +0000
Message-ID: <581531.patch.019b355e7912@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/019b355e7912bc1c7ffbc07d461690b2e34b3f94
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204709.-Afq8duxg157cITPijFpjRehS2ymhz3PbQbJZ7WkdSc@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index ccb88c7b4828..a5eebc3cdc9c 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.8";
+  version = "0.7.9";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-+/ZGfUen35SmAKZEOl6tCvIUfzXS6+9v0GhLqGb93P8=";
+    hash = "sha256-9wjMczBidpUstbJGK321MfR4GrlzaI398g/s5sQaUdA=";
   };
 
-  cargoHash = "sha256-Pw2aOAKaJHLP67Jgqt70Cgw4Bac8DRTNYJAMyCvS7wY=";
+  cargoHash = "sha256-virQjJJ40H5f282GsZhz9MwBQsAEkH/SmpBEshFX7hM=";
 
   nativeBuildInputs = [
     pkg-config
