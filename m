From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folia-major: 0.8.4 -> 0.8.6
Date: Sat, 26 Dec 2026 19:14:16 +0000
Message-ID: <607733.patch.2cfbda7ea37c@nixpkgs.nixlore.dev>
In-Reply-To: <607733@nixpkgs.nixlore.dev>
References: <607733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607733/commits/2cfbda7ea37ca3fc1c0f032a371c8f1091229fb4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folia-major/package.nix  | 6 +++---
 pkgs/by-name/fo/folia-major/sources.json | 8 ++++++++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index 7c1d4aa2d922..fb20aef81f02 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -30,7 +30,7 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "folia-major";
-  version = "0.8.4";
+  version = "0.8.6";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -44,10 +44,10 @@ buildNpmPackage (finalAttrs: {
       git -C "$out" rev-parse HEAD > "$out/COMMIT"
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
-    hash = "sha256-Wlh/kLc0GWpPD6RphoyX99oZFuuid8wZyiPJyNNEgtw=";
+    hash = "sha256-N8pRw8zPWM7ebWNRmPfqUVZx/nVOcVWWcBh4IPHF3BM=";
   };
 
-  npmDepsHash = "sha256-lkEGz9aKzchLWOSoc1g57+Vx4gQplxlFnWA2NbTlNrs=";
+  npmDepsHash = "sha256-QwrH7W+5mYLS5dHCMATYGOJGBxjl3o0mBJaoI33GvQk=";
 
   nativeBuildInputs = [
     jq
diff --git a/pkgs/by-name/fo/folia-major/sources.json b/pkgs/by-name/fo/folia-major/sources.json
index d8edb12764e7..4d881898e600 100644
--- a/pkgs/by-name/fo/folia-major/sources.json
+++ b/pkgs/by-name/fo/folia-major/sources.json
@@ -15,6 +15,14 @@
     {
       "url": "https://github.com/chthollyphile/folia-major/releases/download/models-v1/htdemucs-wgsl.bin",
       "hash": "sha256-J9UzGnSk4jsYFys9WdA3jmmP15vA0P7TMW2nfjo32NE="
+    },
+    {
+      "url": "https://github.com/chthollyphile/folia-major/releases/download/models-v1/strokes-full6-wgsl.bin",
+      "hash": "sha256-JDYeyy8Ej+kaGIAYZECQstOfCaI5zXccOridh4YcFCw="
+    },
+    {
+      "url": "https://github.com/chthollyphile/folia-major/releases/download/models-v1/strokes-own2-wgsl.bin",
+      "hash": "sha256-Df9k7GuaUbF4KyrOvzWEdqqgJbHAb+qd8N44iQhASCU="
     }
   ],
   "windowtolayer": {
