From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] crate2nix: 0.15.0 -> 0.16.0
Date: Mon, 21 Dec 2026 00:52:27 +0000
Message-ID: <605284.patch.9819823ac6ea@nixpkgs.nixlore.dev>
In-Reply-To: <605284@nixpkgs.nixlore.dev>
References: <605284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605284/commits/9819823ac6ea4a2244006249afb37a0c4522fa93
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/cr/crate2nix/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/cr/crate2nix/package.nix b/pkgs/by-name/cr/crate2nix/package.nix
index 170e53124ab1..4e3046191fec 100644
--- a/pkgs/by-name/cr/crate2nix/package.nix
+++ b/pkgs/by-name/cr/crate2nix/package.nix
@@ -12,7 +12,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "crate2nix";
-  version = "0.15.0";
+  version = "0.16.0";
 
   __structuredAttrs = true;
 
@@ -20,12 +20,12 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "nix-community";
     repo = "crate2nix";
     tag = finalAttrs.version;
-    hash = "sha256-SUuruvw1/moNzCZosHaa60QMTL+L9huWdsCBN6XZIic=";
+    hash = "sha256-PAZu7Ft0SDIhsaoAoWpRIohfYzn3genSGt8fFCPzXDk=";
   };
 
   sourceRoot = "${finalAttrs.src.name}/crate2nix";
 
-  cargoHash = "sha256-q/nPKNXZ1eJijeTBXA6Uuz235p+Q1uilXY5a/s8btMM=";
+  cargoHash = "sha256-bPfm2wDMRKAKSOSGeVwxv/7V+i2XqC3JYMLSO+f5OTg=";
 
   nativeBuildInputs = [
     makeWrapper
