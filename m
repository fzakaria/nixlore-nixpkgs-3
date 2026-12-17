From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurelia: 0.6.0 -> 0.6.2
Date: Thu, 17 Dec 2026 14:46:39 +0000
Message-ID: <603801.patch.b27e33d6ceca@nixpkgs.nixlore.dev>
In-Reply-To: <603801@nixpkgs.nixlore.dev>
References: <603801@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603801/commits/b27e33d6cecab630446265b1d698cbe6042fc072
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/Drackrath/Aurelia/releases/tag/v0.6.2
https://github.com/Drackrath/Aurelia/compare/v0.6.0...v0.6.2
---
 pkgs/by-name/au/aurelia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
index 438090cf8bb9..baf2529ace43 100644
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -15,7 +15,7 @@
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aurelia";
-  version = "0.6.0";
+  version = "0.6.2";
 
   __structuredAttrs = true;
 
@@ -23,7 +23,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Drackrath";
     repo = "Aurelia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ZPgu8AWo11PXaxb734FWBAL9q3l6VOgHs8dDEFsHSAw=";
+    hash = "sha256-6wPrjWVeQpSqXxnKg7ORz8cmYnY0WKWmbGsCtg7kYOs=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -34,7 +34,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     xz
   ];
 
-  cargoHash = "sha256-OtrGVE/RHzVBF0/wpMEfv43gSD4EMLdznzcyDNADr40=";
+  cargoHash = "sha256-LDGj+1sIaXA6IKyiVKiuyFzzMcqb2lOM6K5sdqnYBxs=";
 
   nativeCheckInputs = [
     cacert
