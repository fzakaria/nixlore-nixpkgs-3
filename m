From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/28] ski: 0.5.2 -> 0.6.0
Date: Sat, 31 Oct 2026 20:46:55 +0000
Message-ID: <581531.patch.0afc305de499@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/0afc305de499de8a1977b9bb21d03f01ad3e43ef
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204655.gz4xEVbWjFmBnP0jkgamLe9a-Uc0RNER8Vt52B1aiIY@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 0fff7ff65e6e..069a49948feb 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.5.2";
+  version = "0.6.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4Ck4SM0vAEGJSZTOq3MT3W+s5rfuotGEyuWrOXydeI4=";
+    hash = "sha256-oNwqysW5MvXQQ5YXQHRMxTISCnC1OhjDfnFe76eqWw4=";
   };
 
-  cargoHash = "sha256-v00zlVzyFkPNNocow4jjf9qfVgoSRx78IT7Dcxv2PU8=";
+  cargoHash = "sha256-8Kcc/rLfZwRGbpYNZeeS0RYdxNM6MkchCMxwwq65FdU=";
 
   nativeBuildInputs = [
     pkg-config
