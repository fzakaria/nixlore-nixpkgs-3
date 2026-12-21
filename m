From: "DrymarchonShaun" <40149778+drymarchonshaun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] millennium: 3.6.3 -> 3.7.0
Date: Mon, 21 Dec 2026 18:19:12 +0000
Message-ID: <605634.patch.62e2b5825649@nixpkgs.nixlore.dev>
In-Reply-To: <605634@nixpkgs.nixlore.dev>
References: <605634@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605634/commits/62e2b5825649bd1040413225d6abda81384b60e1
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/SteamClientHomebrew/Millennium/compare/v3.6.3...v3.7.0
(cherry picked from commit 1763829e5f07b7356130bf0db6a751acafe524db)
---
 pkgs/by-name/mi/millennium/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/millennium/package.nix b/pkgs/by-name/mi/millennium/package.nix
index 61585b38893b..60396435ed2e 100644
--- a/pkgs/by-name/mi/millennium/package.nix
+++ b/pkgs/by-name/mi/millennium/package.nix
@@ -30,7 +30,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "millennium";
-  version = "3.6.3";
+  version = "3.7.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -39,7 +39,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "SteamClientHomebrew";
     repo = "Millennium";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-UZQSHMsAaYTcx1TDAI7FTqVRsMpB1jLBL8kYKivwbYo=";
+    hash = "sha256-W7QYDRVxsAAxHIDlwDmDrpIiS3jAGiDT52vkL9Ji1pY=";
   };
 
   nativeBuildInputs = [
@@ -97,7 +97,7 @@ stdenv.mkDerivation (finalAttrs: {
   cargoRoot = "src/instrumentation/loopback";
   cargoDeps = rustPlatform.fetchCargoVendor {
     inherit (finalAttrs) src cargoRoot;
-    hash = "sha256-8XGEBVYgNYEgkfR67m5pKxCEovSAhctAWoB87Y5JAuM=";
+    hash = "sha256-S3ScLyZQiCFE6oOG83x8HH/OShhOby3z29e9xgvVcdw=";
   };
 
   buildInputs = [
