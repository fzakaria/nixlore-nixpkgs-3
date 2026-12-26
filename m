From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] stalwart_1: 1.3.1 -> 1.3.2
Date: Sat, 26 Dec 2026 20:32:34 +0000
Message-ID: <607759.patch.3b2b0efad420@nixpkgs.nixlore.dev>
In-Reply-To: <607759@nixpkgs.nixlore.dev>
References: <607759@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607759/commits/3b2b0efad420ee6559df7a77db665fa8b08cfe14
X-GitHub-Login: dshatz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/stalwart/compare/v1.3.1...v1.3.2
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.3.2
---
 pkgs/by-name/st/stalwart_1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index 5d157ec22402..0b2438dcb834 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -22,7 +22,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.3.1";
+  version = "1.3.2";
 
   __structuredAttrs = true;
 
@@ -30,10 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-FTjwADmT/qzSVoCoWCrRk7vMAxudMrtwxrmqyjivQO4=";
+    hash = "sha256-I0pgDsywRipQsQflgDFnrd2cufIjnz9xFzsXekc9Hw4=";
   };
 
-  cargoHash = "sha256-3iakyzAJCv0u/iBrS28kM95noTV7mX/faURMgWONx90=";
+  cargoHash = "sha256-oB0a2PwZ/IAqTpufvgXq+LwufT9enZt/QcYQ3OvcZs8=";
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
