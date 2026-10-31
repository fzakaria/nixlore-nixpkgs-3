From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 08/28] ski: 0.4.8 -> 0.5.0
Date: Sat, 31 Oct 2026 20:46:52 +0000
Message-ID: <581531.patch.ec5095088100@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/ec5095088100ca0086fe505b4596e0cebf10f2a5
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204652.wC3yvxiBRPHclHRPeTDBHuVMWVQdRm2kvuaHYblfVcI@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index b169a6f80047..592f4ea17440 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -46,7 +46,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.4.8";
+  version = "0.5.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -55,10 +55,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bC9dFen8JivHpZ+UKMpFBlTDVLKPnY8e5Mi1lBYPqLw=";
+    hash = "sha256-Vh9/cdVG/xb9rLfyTCHfbJX9bOxp7UN59e4hnD/z+6I=";
   };
 
-  cargoHash = "sha256-Q4tNxTz7B5n996Rz7ADtO38vY8SfaxtfBFApP1ZnV80=";
+  cargoHash = "sha256-S0nG6SueEl2tmJEWzAmTwLoOnqgKZgGFWWTrS5QCp/c=";
 
   nativeBuildInputs = [
     pkg-config
