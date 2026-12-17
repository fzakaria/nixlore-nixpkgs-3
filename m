From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] automatic-timezoned: 2.0.177 -> 2.0.178
Date: Thu, 17 Dec 2026 13:36:40 +0000
Message-ID: <603771.patch.04f65c6cee4a@nixpkgs.nixlore.dev>
In-Reply-To: <603771@nixpkgs.nixlore.dev>
References: <603771@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603771/commits/04f65c6cee4aa1b7d86a48a15c8336bf4aac692c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/au/automatic-timezoned/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/automatic-timezoned/package.nix b/pkgs/by-name/au/automatic-timezoned/package.nix
index efc1bbeaac04..669a1d225eb2 100644
--- a/pkgs/by-name/au/automatic-timezoned/package.nix
+++ b/pkgs/by-name/au/automatic-timezoned/package.nix
@@ -7,7 +7,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "automatic-timezoned";
-  version = "2.0.177";
+  version = "2.0.178";
 
   __structuredAttrs = true;
 
@@ -15,10 +15,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "maxbrunet";
     repo = "automatic-timezoned";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-Pyega3GDcI83zZvpMldGhBJAYLSSa/VS+inKF2khQLw=";
+    hash = "sha256-a7siN8yaIefDP1R+sGK0XVLizlWWPQ1IFBUHf3/iJOo=";
   };
 
-  cargoHash = "sha256-/XsjJfXAZOpLDcJgbkCi7Gw9p+d04/FyzdiMBPQ7b+Q=";
+  cargoHash = "sha256-mP7lUzHdgUYSN1ZoOItetV5OHA++cjF6wiYE2My9x+4=";
 
   nativeInstallCheckInputs = [ versionCheckHook ];
   doInstallCheck = true;
