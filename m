From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] flare-signal: 0.23.3 -> 0.23.4
Date: Mon, 28 Dec 2026 21:58:55 +0000
Message-ID: <608684.patch.0cf2baaaf873@nixpkgs.nixlore.dev>
In-Reply-To: <608684@nixpkgs.nixlore.dev>
References: <608684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608684/commits/0cf2baaaf87328421e212cf4b11b9c6317f88108
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://gitlab.com/schmiddi-on-mobile/flare/-/compare/0.23.3...0.23.4

Changelog: https://gitlab.com/schmiddi-on-mobile/flare/-/blob/0.23.4/CHANGELOG.md
---
 pkgs/by-name/fl/flare-signal/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fl/flare-signal/package.nix b/pkgs/by-name/fl/flare-signal/package.nix
index 0267f048ec85..82d68966d0c9 100644
--- a/pkgs/by-name/fl/flare-signal/package.nix
+++ b/pkgs/by-name/fl/flare-signal/package.nix
@@ -27,7 +27,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "flare";
-  version = "0.23.3";
+  version = "0.23.4";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -36,12 +36,12 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "schmiddi-on-mobile";
     repo = "flare";
     tag = finalAttrs.version;
-    hash = "sha256-TAHCGf9nfbP7CQdGbohFjnvqzTJi44J6dhe+4R2Egfs=";
+    hash = "sha256-6KDeMjrxeBUUlWR7ziB5K9+5RLHdXlXq2uegbm6MZ7A=";
   };
 
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) pname version src;
-    hash = "sha256-DocEvZXMCkbRkrJedG5bBnyFcj1hLbcmxBtUrwZoLc4=";
+    hash = "sha256-v9CiHVMaXGxoMvndY1bI085Czryw4fWl1XQEhrY3muM=";
   };
 
   nativeBuildInputs = [
