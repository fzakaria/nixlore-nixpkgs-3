From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fuc: 3.2.1 -> 3.3.0
Date: Sun, 20 Dec 2026 07:30:51 +0000
Message-ID: <604963.patch.558624676cf8@nixpkgs.nixlore.dev>
In-Reply-To: <604963@nixpkgs.nixlore.dev>
References: <604963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604963/commits/558624676cf8c3c4c7c989fe764b556d2b382f48
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fu/fuc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fu/fuc/package.nix b/pkgs/by-name/fu/fuc/package.nix
index 392a50d0d048..3aa67a0f0500 100644
--- a/pkgs/by-name/fu/fuc/package.nix
+++ b/pkgs/by-name/fu/fuc/package.nix
@@ -8,7 +8,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fuc";
-  version = "3.2.1";
+  version = "3.3.0";
 
   __structuredAttrs = true;
 
@@ -16,10 +16,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "SUPERCILEX";
     repo = "fuc";
     tag = finalAttrs.version;
-    hash = "sha256-jn553QosWi7avgSjT72lL8auVVd/n4+5MDCJAquflgs=";
+    hash = "sha256-5s43QAPMHcfSobwI15M8hks8/8rcvlvBl4JnULd9GaU=";
   };
 
-  cargoHash = "sha256-kxaB3R9V8JG2EdLfGFrP12wt9TZco7QfpfNbLQZDq30=";
+  cargoHash = "sha256-sbD6jtos1H9TFJkn+kC67ylDil96pULQpYXMEfSdbe4=";
 
   env.RUSTC_BOOTSTRAP = 1;
 
