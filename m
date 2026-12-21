From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hk: 2.16.0 -> 2.18.0
Date: Mon, 21 Dec 2026 02:14:23 +0000
Message-ID: <605314.patch.5808c38dbb4f@nixpkgs.nixlore.dev>
In-Reply-To: <605314@nixpkgs.nixlore.dev>
References: <605314@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605314/commits/5808c38dbb4f835cc3a01e0a9b203adcae24dd68
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/hk/hk/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/hk/hk/package.nix b/pkgs/by-name/hk/hk/package.nix
index 7d03f6dc4083..646e1aa6a970 100644
--- a/pkgs/by-name/hk/hk/package.nix
+++ b/pkgs/by-name/hk/hk/package.nix
@@ -20,7 +20,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hk";
-  version = "2.16.0";
+  version = "2.18.0";
 
   __structuredAttrs = true;
 
@@ -28,10 +28,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "jdx";
     repo = "hk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-QLBeX3OkQmcy6UlNIjmTT6Km5x2ul9td8EabXBRnyTg=";
+    hash = "sha256-MoIVm5yvWF2u9puWcXmun2I44Gq5G4aFOTfwx2RSbcs=";
   };
 
-  cargoHash = "sha256-SWEms4lK/WpPgbIxJ9YlCiHu0Fdj5LCZcP2Wrsb9NUs=";
+  cargoHash = "sha256-LyJ91Qdx4b8m7qDYnI9F24yMDvC1Oglen7M/TnatF5Q=";
 
   nativeBuildInputs = [
     installShellFiles
