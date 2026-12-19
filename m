From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tzf-rs: 2.3.0 -> 2.3.1
Date: Sat, 19 Dec 2026 07:12:40 +0000
Message-ID: <604549.patch.6cce0d075a2e@nixpkgs.nixlore.dev>
In-Reply-To: <604549@nixpkgs.nixlore.dev>
References: <604549@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604549/commits/6cce0d075a2eadc645ee8af0f70f2dfb92bfa15a
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/tz/tzf-rs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tz/tzf-rs/package.nix b/pkgs/by-name/tz/tzf-rs/package.nix
index 01c3f6ce98d1..b1b0b63fd386 100644
--- a/pkgs/by-name/tz/tzf-rs/package.nix
+++ b/pkgs/by-name/tz/tzf-rs/package.nix
@@ -6,7 +6,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "tzf-rs";
-  version = "2.3.0";
+  version = "2.3.1";
 
   __structuredAttrs = true;
 
@@ -14,7 +14,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ringsaturn";
     repo = "tzf-rs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KVhsPN7zU5VbaLksA5nQpZxft7ZzCClkL9nRjgyblPg=";
+    hash = "sha256-IRI46DIvwftoP/z7l2w+2ccNQjccGsNWtykzLrB6GRA=";
   };
 
   buildFeatures = [
@@ -22,7 +22,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     "export-geojson"
   ];
 
-  cargoHash = "sha256-WBj9UkV9dejyxnaVAkJzAL+BWarKwMv0mdrHSw9XNys=";
+  cargoHash = "sha256-bVQxAGrXx1xMSgV2TmuCmmtdeMToBtJzH0DwjWeEmAM=";
 
   passthru.updateScript = nix-update-script { };
 
