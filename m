From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 10/28] ski: 0.5.1 -> 0.5.2
Date: Sat, 31 Oct 2026 20:46:54 +0000
Message-ID: <581531.patch.a0dc4aa739c5@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/a0dc4aa739c5437af9eea62fb06c39f6207bb4a9
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204654.Nppn_mstsT3uUIyDupUkB14fc_-iwfIcYQBRm0bUhXo@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index a4b63357fcf6..0fff7ff65e6e 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.5.1";
+  version = "0.5.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-R5XmqtGB1wD6IQQcuQV9OplP7W7aD1LLhEDS9PJ07t8=";
+    hash = "sha256-4Ck4SM0vAEGJSZTOq3MT3W+s5rfuotGEyuWrOXydeI4=";
   };
 
-  cargoHash = "sha256-i9UBGwBaVWASf2GwlfRyPHyALdevMdDLH7yHaZjvgAE=";
+  cargoHash = "sha256-v00zlVzyFkPNNocow4jjf9qfVgoSRx78IT7Dcxv2PU8=";
 
   nativeBuildInputs = [
     pkg-config
