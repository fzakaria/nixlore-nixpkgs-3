From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/35] ski: 0.7.14 -> 0.7.15
Date: Sat, 31 Oct 2026 20:47:15 +0000
Message-ID: <581531.patch.67631f9ff5aa@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/67631f9ff5aa5d673100438e3c041a40e97e1430
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204715._vR5M79JiCVgvj7LqtSyyUBMViGNpc8jaBzD-URyOSI@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 48c1438e12f2..9be4d97ee802 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.14";
+  version = "0.7.15";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iIq59XlOsk8kz/6Vuezlr3Ysm5q7bbArsmHHmpGqNdg=";
+    hash = "sha256-jBOawo4UOwXexdVNsg+LkXEMdGGpMPpb8k5t+m8+1zA=";
   };
 
-  cargoHash = "sha256-DUKGseou+UkwUOoFOOBJp0kj8Q/ivUWw5maNDni8PlE=";
+  cargoHash = "sha256-9vs4LjVCLXOnCLNc9cszbI7VO8yT13YR/PPElhBiDK0=";
 
   nativeBuildInputs = [
     pkg-config
