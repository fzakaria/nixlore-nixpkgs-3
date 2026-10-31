From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 09/28] ski: 0.5.0 -> 0.5.1
Date: Sat, 31 Oct 2026 20:46:53 +0000
Message-ID: <581531.patch.aa9bff50c50e@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/aa9bff50c50ef1222037cc50eb6319107d5dfaf6
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204653.wFaFZbYZcbWZn9-tzQAyGJfyFZlg9_f1Rbdjxt1q3Cw@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 592f4ea17440..a4b63357fcf6 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.5.0";
+  version = "0.5.1";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Vh9/cdVG/xb9rLfyTCHfbJX9bOxp7UN59e4hnD/z+6I=";
+    hash = "sha256-R5XmqtGB1wD6IQQcuQV9OplP7W7aD1LLhEDS9PJ07t8=";
   };
 
-  cargoHash = "sha256-S0nG6SueEl2tmJEWzAmTwLoOnqgKZgGFWWTrS5QCp/c=";
+  cargoHash = "sha256-i9UBGwBaVWASf2GwlfRyPHyALdevMdDLH7yHaZjvgAE=";
 
   nativeBuildInputs = [
     pkg-config
