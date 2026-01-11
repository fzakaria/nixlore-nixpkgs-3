From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] stalwart_1: 1.2.4 -> 1.3.1
Date: Sun, 11 Jan 2026 05:17:36 +0000
Message-ID: <478929.patch.05f0aac1beeb@nixpkgs.nixlore.dev>
In-Reply-To: <478929@nixpkgs.nixlore.dev>
References: <478929@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/478929/commits/05f0aac1beeb960ed2873444246f01d5e43b135a
X-GitHub-Login: DeimElias
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/stalwart/compare/v1.2.4...v1.3.1
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.3.1
---
 pkgs/by-name/st/stalwart_1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index d731cdb74fdb..5d157ec22402 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -22,7 +22,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.2.4";
+  version = "1.3.1";
 
   __structuredAttrs = true;
 
@@ -30,10 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-bppWkXSE4sbDEcv5iOP/MJfov0PP3QLcKF+wxk1sf0c=";
+    hash = "sha256-FTjwADmT/qzSVoCoWCrRk7vMAxudMrtwxrmqyjivQO4=";
   };
 
-  cargoHash = "sha256-gLD4CWx53wsktQVZ9eZ1S8XeW9CwDSXWvRkbO9J+Kck=";
+  cargoHash = "sha256-3iakyzAJCv0u/iBrS28kM95noTV7mX/faURMgWONx90=";
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
