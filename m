From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mcpc: 0.8.0 -> 0.9.0
Date: Tue, 29 Dec 2026 04:15:34 +0000
Message-ID: <608798.patch.6a834d32ae0d@nixpkgs.nixlore.dev>
In-Reply-To: <608798@nixpkgs.nixlore.dev>
References: <608798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608798/commits/6a834d32ae0d11493f82c409ae19f9b6e4e76c15
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/mc/mcpc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mc/mcpc/package.nix b/pkgs/by-name/mc/mcpc/package.nix
index 410c862935b8..155bdd4cab7a 100644
--- a/pkgs/by-name/mc/mcpc/package.nix
+++ b/pkgs/by-name/mc/mcpc/package.nix
@@ -13,7 +13,7 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "mcpc";
-  version = "0.8.0";
+  version = "0.9.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -22,14 +22,14 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     owner = "apify";
     repo = "mcpc";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jFuvJuSRrWaw9I6axZVqQ5S0LRpVbu3avsEFV3XR2+Q=";
+    hash = "sha256-daAbyQIEaP3mGKR77ap0U0s+nDun9JCBH4KcqC342MU=";
   };
 
   pnpmDeps = fetchPnpmDeps {
     inherit (finalAttrs) pname version src;
     pnpm = pnpm_10;
     fetcherVersion = 5;
-    hash = "sha256-EwlILfwggh6JDafbEb5frVzn3qnWVElaUGOmTpA7SqA=";
+    hash = "sha256-+9ivm61t0DPDNxZb3prEvn8DJnu2ID7eQvGPeF/FfxY=";
   };
 
   nativeBuildInputs = [
