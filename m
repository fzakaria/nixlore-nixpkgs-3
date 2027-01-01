From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] radicle-explorer: 0-unstable-2026-11-23 -> 0-unstable-2026-12-01
Date: Fri, 01 Jan 2027 09:51:56 +0000
Message-ID: <610097.patch.aabee980737a@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/aabee980737a1623cccb83ff6fae89ef8710249c
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit c1ef14ccfcf666976a4cdec3f3dcb4ca8969f299)
---
 pkgs/by-name/ra/radicle-explorer/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index 75d1ed523118..9d329ba7e667 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -10,12 +10,12 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "radicle-explorer";
-  version = "0-unstable-2026-11-23";
+  version = "0-unstable-2026-12-01";
 
   src = fetchFromRadicle {
     seed = "seed.radicle.dev";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
-    rev = "90166426ef452298dd2e76b7065fa0a43dea34d1";
+    rev = "18788fecb722c3cbc6647770489e138ccfefb0ef";
     nonConeMode = true;
     sparseCheckout = [
       "/explorer"
@@ -23,7 +23,7 @@ buildNpmPackage (finalAttrs: {
       "/package.json"
       "/shared"
     ];
-    hash = "sha256-6piNgPZlpa7vDx9yD4hMACUjjesmODZ5CAirgOaEuQk=";
+    hash = "sha256-mLc0qWfxoUCdGimWJktEKZ7kJ1nXScF96melRR5WaLc=";
   };
 
   npmDepsHash = "sha256-snCaZtx4PVot+zo7iH8mLBLEzoGEb+wCfpKzoygXzlU=";
