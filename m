From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 16/28] ski: 0.6.4 -> 0.7.0
Date: Sat, 31 Oct 2026 20:47:00 +0000
Message-ID: <581531.patch.043b159a18d4@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/043b159a18d441d83768d2d890d152d555d68562
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204700.vjsNDfMRoRjG2IJkEYqJNJpPqGoLPe8imQigL96y7Sg@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index e4a947bcc257..fb9b66a074e0 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.6.4";
+  version = "0.7.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TxyzQyWYI41j+X8CYpCrgbWVHJv227wSNJndLOLTSdI=";
+    hash = "sha256-HrWpZKgiyL/8hNVYvSlNQkxxUgSwhzKMoRM4kpo/rPM=";
   };
 
-  cargoHash = "sha256-tjnTu8JtYhnuMIydwvW2eo7CmPjjvB1UJYMpE3wPfMA=";
+  cargoHash = "sha256-dWAosb2GiGj3oJEqVlGfXy1EfpMCBZa9uhlylvE2lqA=";
 
   nativeBuildInputs = [
     pkg-config
