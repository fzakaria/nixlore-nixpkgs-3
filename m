From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurelia: 0.7.0 -> 0.7.1
Date: Mon, 21 Dec 2026 20:29:52 +0000
Message-ID: <605696.patch.127aff360f11@nixpkgs.nixlore.dev>
In-Reply-To: <605696@nixpkgs.nixlore.dev>
References: <605696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605696/commits/127aff360f11b259e6876e8869c5b5f16b49207e
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Drackrath/Aurelia/releases/tag/v0.7.1
Diff: https://github.com/Drackrath/Aurelia/compare/v0.7.0...v0.7.1
---
 pkgs/by-name/au/aurelia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
index 180b87153723..bec912cfbb0f 100644
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -16,7 +16,7 @@
 
 rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aurelia";
-  version = "0.7.0";
+  version = "0.7.1";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Drackrath";
     repo = "Aurelia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-eF0w53mYvQDsOzkVuRDMSuHQrfGnhO8NMXIjeHrKr7A=";
+    hash = "sha256-GJCpr9r+SrD5hQLT8yOxMLg2v8ECw7zzErvtY7USbeA=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -36,7 +36,7 @@ rustPackages_1_100.rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  cargoHash = "sha256-t0mANq9kzGlP2PFIdIyBWvl02pu7SbBEMKpNrjPhTCA=";
+  cargoHash = "sha256-uB1Ht2D0YVc0+gcKT/npxUioup1R/yeUrZg4/MnI54w=";
 
   nativeCheckInputs = [
     cacert
