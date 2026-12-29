From: "Ali Rizvi" <contact@frontear.dev>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] iloader: 2.4.5 -> 2.4.9
Date: Tue, 29 Dec 2026 08:16:29 +0000
Message-ID: <608841.patch.78520661d378@nixpkgs.nixlore.dev>
In-Reply-To: <608841@nixpkgs.nixlore.dev>
References: <608841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608841/commits/78520661d378b28d2adbbd5ca47fa304065fe0a0
X-GitHub-Login: Frontear
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/il/iloader/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/il/iloader/package.nix b/pkgs/by-name/il/iloader/package.nix
index e58951003911..b06766535c0f 100644
--- a/pkgs/by-name/il/iloader/package.nix
+++ b/pkgs/by-name/il/iloader/package.nix
@@ -24,13 +24,13 @@ rustPlatform.buildRustPackage (finalAttrs: {
   __structuredAttrs = true;
 
   pname = "iloader";
-  version = "2.4.5";
+  version = "2.4.9";
 
   src = fetchFromGitHub {
     owner = "nab138";
     repo = "iloader";
     rev = "v${finalAttrs.version}";
-    sha256 = "sha256-SRm/9ruq25yREaurbCgB5MTkUfISLAGAONbSFdAwHeM=";
+    sha256 = "sha256-0ydSpQESOdyj2ukm40CQQ01U5ADXFQbRy9TkYDzdxsI=";
   };
 
   nodeModules = stdenv.mkDerivation {
@@ -66,14 +66,14 @@ rustPlatform.buildRustPackage (finalAttrs: {
       runHook postInstall
     '';
 
-    outputHash = "sha256-/RygNjOd+O1dZsyuU/1zabcXoeDzgI9Eka1X0jjDEAw=";
+    outputHash = "sha256-Y1EIr9RL3kMe2TQyPgZVyeod466fQ3Df2rklAb9LaGU=";
     outputHashAlgo = "sha256";
     outputHashMode = "recursive";
   };
 
   cargoRoot = "src-tauri";
   buildAndTestSubdir = "src-tauri";
-  cargoHash = "sha256-6DfYuR102Bu/+Eyca8urd/65jIHytvlqZYwsTrf+4Pk=";
+  cargoHash = "sha256-3P2cr/+kKi0R983Owbdci5y8+HT85DlEqxOVD4yiRTc=";
 
   doCheck = false;
 
