From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 07/28] ski: 0.4.7 -> 0.4.8
Date: Sat, 31 Oct 2026 20:46:51 +0000
Message-ID: <581531.patch.6679ed85f32c@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/6679ed85f32cb753e4111b379466034ed44fc699
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204651.hqKRH-jvMtF9X9zgy9266Uoc2o9eSEhPbyfrVXC2PN4@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 52b8908c1329..b169a6f80047 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.4.7";
+  version = "0.4.8";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-fE3lDJXOKVehsC/KT0OFg3c5yo0gc+AT2Pzqy9K86vI=";
+    hash = "sha256-bC9dFen8JivHpZ+UKMpFBlTDVLKPnY8e5Mi1lBYPqLw=";
   };
 
-  cargoHash = "sha256-aze8Na/RieS8uRZtyUxm4UxKrt9PSs+aJ+df6WeoG2s=";
+  cargoHash = "sha256-Q4tNxTz7B5n996Rz7ADtO38vY8SfaxtfBFApP1ZnV80=";
 
   nativeBuildInputs = [
     pkg-config
