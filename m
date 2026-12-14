From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] folia-major: 0.8.2 -> 0.8.4
Date: Mon, 14 Dec 2026 18:34:49 +0000
Message-ID: <602423.patch.1347f2c4501f@nixpkgs.nixlore.dev>
In-Reply-To: <602423@nixpkgs.nixlore.dev>
References: <602423@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602423/commits/1347f2c4501f07dc65eb1502294c1014375f49d1
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/folia-major/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/folia-major/package.nix b/pkgs/by-name/fo/folia-major/package.nix
index 2e016d7318a8..7c1d4aa2d922 100644
--- a/pkgs/by-name/fo/folia-major/package.nix
+++ b/pkgs/by-name/fo/folia-major/package.nix
@@ -30,7 +30,7 @@ let
 in
 buildNpmPackage (finalAttrs: {
   pname = "folia-major";
-  version = "0.8.2";
+  version = "0.8.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -44,10 +44,10 @@ buildNpmPackage (finalAttrs: {
       git -C "$out" rev-parse HEAD > "$out/COMMIT"
       find "$out" -name .git -print0 | xargs -0 rm -rf
     '';
-    hash = "sha256-eW0psVSK28i+LhSR4yy8x+R4pDgzoeKMuuBevxRzmSo=";
+    hash = "sha256-Wlh/kLc0GWpPD6RphoyX99oZFuuid8wZyiPJyNNEgtw=";
   };
 
-  npmDepsHash = "sha256-2NkpJUa2v7KeeAtUWn+3DFEbUmPGD3oDspOMa+9CgVY=";
+  npmDepsHash = "sha256-lkEGz9aKzchLWOSoc1g57+Vx4gQplxlFnWA2NbTlNrs=";
 
   nativeBuildInputs = [
     jq
