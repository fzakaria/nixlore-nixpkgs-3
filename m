From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/28] ski: 0.4.6 -> 0.4.7
Date: Sat, 31 Oct 2026 20:46:50 +0000
Message-ID: <581531.patch.1ba2ff307641@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/1ba2ff3076417f790f14d01399ba024aabd9ffee
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204650.Vm7CXlcHbbHUovlG28qRBfyfhNSsXjrdcByAdRcybJk@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 299ec1a88907..52b8908c1329 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.4.6";
+  version = "0.4.7";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-oqXSVNOwvmmwKlfecVCFTli12e6QJpxAFxsR+TKMBq4=";
+    hash = "sha256-fE3lDJXOKVehsC/KT0OFg3c5yo0gc+AT2Pzqy9K86vI=";
   };
 
-  cargoHash = "sha256-l3qBZJNz4WPyONm8N4XaPkQlFZ2m6jMjKPiqGkP767s=";
+  cargoHash = "sha256-aze8Na/RieS8uRZtyUxm4UxKrt9PSs+aJ+df6WeoG2s=";
 
   nativeBuildInputs = [
     pkg-config
