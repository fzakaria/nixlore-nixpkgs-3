From: "Darren Rambaud" <225436867+debtquity@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] stalwart_1: 1.3.2 -> 1.4.0
Date: Mon, 28 Dec 2026 18:35:45 +0000
Message-ID: <608605.patch.be9f95f08e6f@nixpkgs.nixlore.dev>
In-Reply-To: <608605@nixpkgs.nixlore.dev>
References: <608605@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608605/commits/be9f95f08e6fe89eeed4d5d324e41c91deefa027
X-GitHub-Login: debtquity
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* diff: https://github.com/stalwartlabs/stalwart/compare/v1.3.2...v1.4.0
* changelog: https://github.com/stalwartlabs/stalwart/releases/tag/v1.4.0
---
 pkgs/by-name/st/stalwart_1/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/st/stalwart_1/package.nix b/pkgs/by-name/st/stalwart_1/package.nix
index 0b2438dcb834..50129cce3608 100644
--- a/pkgs/by-name/st/stalwart_1/package.nix
+++ b/pkgs/by-name/st/stalwart_1/package.nix
@@ -22,7 +22,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "stalwart" + (lib.optionalString stalwartEnterprise "-enterprise");
-  version = "1.3.2";
+  version = "1.4.0";
 
   __structuredAttrs = true;
 
@@ -30,10 +30,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "stalwartlabs";
     repo = "stalwart";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-I0pgDsywRipQsQflgDFnrd2cufIjnz9xFzsXekc9Hw4=";
+    hash = "sha256-hi/1ihekxnADiRaJquPWuveg1Eq/Zb3/wM3bsjppUS0=";
   };
 
-  cargoHash = "sha256-oB0a2PwZ/IAqTpufvgXq+LwufT9enZt/QcYQ3OvcZs8=";
+  cargoHash = "sha256-MOoZK15Aq/76GUEWkFpcBc08hgv9qrC+km9Dzj7Ddh8=";
 
   env = {
     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
