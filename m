From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rumdl: 0.3.10 -> 0.4.2
Date: Thu, 24 Dec 2026 05:23:22 +0000
Message-ID: <606782.patch.69d18b5b9c63@nixpkgs.nixlore.dev>
In-Reply-To: <606782@nixpkgs.nixlore.dev>
References: <606782@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606782/commits/69d18b5b9c63df616dd48ccd8ca5e07007fc4e92
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 4e33156d46ec9bb57c7c38c33bed6bd76ad83c73)
---
 pkgs/by-name/ru/rumdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index b80e06e5c8ed..45df31b02935 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.3.10";
+  version = "0.4.2";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-wRG1K+nrlGoDhNO2jxKZyBmaBuF6KLyHiyAkdSlyEpU=";
+    hash = "sha256-lo/Ib6s/aV+ys3j2xhvYyrXXRT9WuJcQ8sswm5goy04=";
   };
 
-  cargoHash = "sha256-huLWBltrsjKfxYjPFqA+QWSnMlAQ+uXPKk7nL4Nmrp8=";
+  cargoHash = "sha256-a8JbdafxFNvQ5IbQxOrlGm4cE+3iMzyMcs0kn+uz29I=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
