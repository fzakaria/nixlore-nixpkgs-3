From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] omniroute: 3.8.55 -> 3.8.56
Date: Fri, 01 Jan 2027 09:52:57 +0000
Message-ID: <610097.patch.e90e4842978d@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/e90e4842978d9eb42d4196617bf9ed1d46cd1c35
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit cc1ca7eecb9c4ebc30df6fb91d66c140d2eac43d)
---
 pkgs/by-name/om/omniroute/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/om/omniroute/package.nix b/pkgs/by-name/om/omniroute/package.nix
index 0db62cb6bcde..515cd868c788 100644
--- a/pkgs/by-name/om/omniroute/package.nix
+++ b/pkgs/by-name/om/omniroute/package.nix
@@ -20,7 +20,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "omniroute";
-  version = "3.8.55";
+  version = "3.8.56";
   __structuredAttrs = true;
   strictDeps = true;
 
@@ -28,7 +28,7 @@ buildNpmPackage (finalAttrs: {
     owner = "cheaper-inference";
     repo = "OmniRoute";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ULyE2q7+6APWARF1CQC5l96l+NwVx0P7mAKI69cR4j0=";
+    hash = "sha256-iVgZFtiBl9RItHH2tGC0fyhXYQF9MLr3z8tSpvmPK8Q=";
   };
 
   patches = [
@@ -42,7 +42,7 @@ buildNpmPackage (finalAttrs: {
   ];
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-uJKnbCggiV2EJHNdFLZfVTtlglfmThgSAD/JrmZghBU=";
+  npmDepsHash = "sha256-hpYQ5VxUFe3Y9UK2x2dYzVAhcNDUs6oaMLsNBTqXVzc=";
 
   env = {
     # Prevent onnxruntime-node to download GPU support files
