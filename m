From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 003/100] radicle-explorer: 0-unstable-2026-12-11 -> 0-unstable-2026-12-24
Date: Fri, 01 Jan 2027 09:51:58 +0000
Message-ID: <610097.patch.fdf6e4f548f8@nixpkgs.nixlore.dev>
In-Reply-To: <610097@nixpkgs.nixlore.dev>
References: <610097@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610097/commits/fdf6e4f548f8d30cad661e688d7615dc6b33284b
X-GitHub-Login: DerDennisOP
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 958ed4c28a10c729245f40f277af4a3a99b02375)
---
 pkgs/by-name/ra/radicle-explorer/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-explorer/package.nix b/pkgs/by-name/ra/radicle-explorer/package.nix
index ac0d02b2bcf7..3fe621a2eeb4 100644
--- a/pkgs/by-name/ra/radicle-explorer/package.nix
+++ b/pkgs/by-name/ra/radicle-explorer/package.nix
@@ -10,12 +10,12 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "radicle-explorer";
-  version = "0-unstable-2026-12-11";
+  version = "0-unstable-2026-12-24";
 
   src = fetchFromRadicle {
     seed = "seed.radicle.dev";
     repo = "z4V1sjrXqjvFdnCUbxPFqd5p4DtH5";
-    rev = "297a0192e2c56b9cd27aff0474150fb0ca6c8fa6";
+    rev = "4b1b4b043a7089aac1fe08bc88142228fb48b7e9";
     nonConeMode = true;
     sparseCheckout = [
       "/explorer"
@@ -23,10 +23,10 @@ buildNpmPackage (finalAttrs: {
       "/package.json"
       "/shared"
     ];
-    hash = "sha256-qPxQzGVahafA7v+nvmYDJ/AO6QwuXHpPjc6YE5pPcwU=";
+    hash = "sha256-Tz4K3izNDh/04NQ32R2AognnMR5UMh7hOqGlxDINCiE=";
   };
 
-  npmDepsHash = "sha256-8dJYWm/UPp8YusejRzbrK4F8Fngt0J3ConNsy1Tlu5U=";
+  npmDepsHash = "sha256-XjLqOWF+ZCOG+s7VuPXZwHyy9RYhIYo2/K64rJ8gM3o=";
 
   npmWorkspace = "explorer";
 
