From: "Mynacol" <git@mynacol.xyz>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] omniroute: 3.8.56 -> 3.8.57
Date: Sat, 02 Jan 2027 15:46:05 +0000
Message-ID: <610661.patch.a28d3edc0346@nixpkgs.nixlore.dev>
In-Reply-To: <610661@nixpkgs.nixlore.dev>
References: <610661@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610661/commits/a28d3edc03463dff7af5eaa8cca558c772a54703
X-GitHub-Login: Mynacol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/om/omniroute/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
index 515cd868c788..2065813006be 100644
--- a/pkgs/by-name/om/omniroute/package.nix
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -20,7 +20,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "omniroute";
-  version = "3.8.56";
+  version = "3.8.57";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     owner = "cheaper-inference";
     repo = "OmniRoute";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iVgZFtiBl9RItHH2tGC0fyhXYQF9MLr3z8tSpvmPK8Q=";
+    hash = "sha256-E2xKq8BA8CtEtSTRFfyhGMODrxTytTAeOHxRbjcGiEs=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
   ];
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-hpYQ5VxUFe3Y9UK2x2dYzVAhcNDUs6oaMLsNBTqXVzc=";
+  npmDepsHash = "sha256-D1YvU2iZRnKqa1rsPHOsucZb+Gtt/8vcYdHDrjNWtro=";
 
   env = {
     # Prevent onnxruntime-node to download GPU support files
