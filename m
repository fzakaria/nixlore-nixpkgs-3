From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/28] ski: 0.4.5 -> 0.4.6
Date: Sat, 31 Oct 2026 20:46:49 +0000
Message-ID: <581531.patch.24a82a591993@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/24a82a591993a570e347e91a8a9074c263f8a5f7
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204649.gasoHMOTvwwdSpjH2MFo-p0G48fvTcV8DqgzTaiD4Qo@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 818f9856efa4..299ec1a88907 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.4.5";
+  version = "0.4.6";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5adNUCGvcSNMF4nEHQVP4/at75cED1zv1pbmFIQ0hPU=";
+    hash = "sha256-oqXSVNOwvmmwKlfecVCFTli12e6QJpxAFxsR+TKMBq4=";
   };
 
-  cargoHash = "sha256-95I3u4pnI7E8XjJffoaKgC/nex+oe8fy0fcYEuiFqgI=";
+  cargoHash = "sha256-l3qBZJNz4WPyONm8N4XaPkQlFZ2m6jMjKPiqGkP767s=";
 
   nativeBuildInputs = [
     pkg-config
