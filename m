From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rerun: 0.46.1 -> 0.47.0
Date: Mon, 21 Dec 2026 08:35:58 +0000
Message-ID: <605386.patch.265b79f7bfbb@nixpkgs.nixlore.dev>
In-Reply-To: <605386@nixpkgs.nixlore.dev>
References: <605386@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605386/commits/265b79f7bfbbcbe5951bdaa9f1d917a2936476bd
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/rerun-io/rerun/compare/0.46.1...0.47.0

Changelog: https://github.com/rerun-io/rerun/blob/0.47.0/CHANGELOG.md
---
 pkgs/by-name/re/rerun/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/re/rerun/package.nix b/pkgs/by-name/re/rerun/package.nix
index 3bb114c0dbe9..40e566f4cf3d 100644
--- a/pkgs/by-name/re/rerun/package.nix
+++ b/pkgs/by-name/re/rerun/package.nix
@@ -43,7 +43,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rerun";
-  version = "0.46.1";
+  version = "0.47.0";
 
   __structuredAttrs = true;
 
@@ -56,7 +56,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rerun-io";
     repo = "rerun";
     tag = finalAttrs.version;
-    hash = "sha256-c9/7GxmuBBW0BO7GBG5EsknGS0cOl4O6rTL5zvIyPzo=";
+    hash = "sha256-AY7INbVQh2LyblPUBrT5DXRshXbG8sRnmlTKmgpzGLg=";
   };
 
   postPatch =
@@ -76,7 +76,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
           'f"--config={WORKSPACE_ROOT / '"'"'.cargo/config.toml'"'"'}",'
     '';
 
-  cargoHash = "sha256-lzypf7iF16ohHzyfgJpfvi7EP0jBGZEyrbV+S0y7Cuo=";
+  cargoHash = "sha256-zYD8zeIfUZ1je1xJiVLex7M/ozLQdnn5pmVXxC/dCZE=";
 
   cargoBuildFlags = [
     "--package"
