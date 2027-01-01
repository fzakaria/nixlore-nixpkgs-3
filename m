From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] radicle-explorer: 0-unstable-2026-12-01 -> 0-unstable-2026-12-11
Date: Fri, 01 Jan 2027 09:51:57 +0000
Message-ID: <610097.patch.bff8ae6dd2c6@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/bff8ae6dd2c6eaf14cbdd6afc7e08a9eac57ed23
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit d0cbe834023f014edf48c20c7525c6dc5df05cd1)
---
 pkgs/by-name/ra/radicle-explorer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index 9d329ba7e667..ac0d02b2bcf7 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -10,12 +10,12 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "radicle-explorer";
-  version = "0-unstable-2026-12-01";
+  version = "0-unstable-2026-12-11";
 
   src = fetchFromRadicle {
     seed = "seed.radicle.dev";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
-    rev = "18788fecb722c3cbc6647770489e138ccfefb0ef";
+    rev = "297a0192e2c56b9cd27aff0474150fb0ca6c8fa6";
     nonConeMode = true;
     sparseCheckout = [
       "/explorer"
@@ -23,10 +23,10 @@ buildNpmPackage (finalAttrs: {
       "/package.json"
       "/shared"
     ];
-    hash = "sha256-mLc0qWfxoUCdGimWJktEKZ7kJ1nXScF96melRR5WaLc=";
+    hash = "sha256-qPxQzGVahafA7v+nvmYDJ/AO6QwuXHpPjc6YE5pPcwU=";
   };
 
-  npmDepsHash = "sha256-snCaZtx4PVot+zo7iH8mLBLEzoGEb+wCfpKzoygXzlU=";
+  npmDepsHash = "sha256-8dJYWm/UPp8YusejRzbrK4F8Fngt0J3ConNsy1Tlu5U=";
 
   npmWorkspace = "explorer";
 
