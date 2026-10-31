From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/28] ski: 0.7.9 -> 0.7.10
Date: Sat, 31 Oct 2026 20:47:10 +0000
Message-ID: <581531.patch.d5dd6ee5f32c@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/d5dd6ee5f32c6c35e2392b66a4f8b567805f5f88
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204710.uyKbf9YNKRyKPDtmeMy8CBrNwElVsYn8nsgkRXjbICg@z>

---
 pkgs/by-name/sk/ski/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index a5eebc3cdc9c..e55c5bf9c31b 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -48,7 +48,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.9";
+  version = "0.7.10";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +57,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9wjMczBidpUstbJGK321MfR4GrlzaI398g/s5sQaUdA=";
+    hash = "sha256-zssPBpdglXqqrkDa/eoz0zYxfZxwk74tvFANQQI6hFA=";
   };
 
-  cargoHash = "sha256-virQjJJ40H5f282GsZhz9MwBQsAEkH/SmpBEshFX7hM=";
+  cargoHash = "sha256-ObzebTzIUZBVEaeYNLhRwqlLSKjm+qpyGp3P/t5sYE4=";
 
   nativeBuildInputs = [
     pkg-config
