From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] automatic-timezoned: 2.0.178 -> 2.0.181
Date: Thu, 05 Nov 2026 21:31:33 +0000
Message-ID: <583792.patch.28723e6fb196@nixpkgs.nixlore.dev>
In-Reply-To: <583792@nixpkgs.nixlore.dev>
References: <583792@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583792/commits/28723e6fb19653e2b713eac7ebc6dd8d0656c5b0
X-GitHub-Login: SandaruKasa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automatic-timezoned/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/automatic-timezoned/package.nix b/pkgs/by-name/au/automatic-timezoned/package.nix
index 669a1d225eb2..c3a30fde5b32 100644
--- a/pkgs/by-name/au/automatic-timezoned/package.nix
+++ b/pkgs/by-name/au/automatic-timezoned/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "automatic-timezoned";
-  version = "2.0.178";
+  version = "2.0.181";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "maxbrunet";
     repo = "automatic-timezoned";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-a7siN8yaIefDP1R+sGK0XVLizlWWPQ1IFBUHf3/iJOo=";
+    hash = "sha256-g4EVtgtzD9MV2EH/zgRgc1vqL5d5s5dbgXysOVeNNZI=";
   };
 
-  cargoHash = "sha256-mP7lUzHdgUYSN1ZoOItetV5OHA++cjF6wiYE2My9x+4=";
+  cargoHash = "sha256-qlpoEPYA5jIazjbQ/mhdokI/2ou3LqF9PQPeQ5CxFAk=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
