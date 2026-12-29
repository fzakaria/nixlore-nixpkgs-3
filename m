From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] aurelia: 0.7.1 -> 0.8.0
Date: Tue, 29 Dec 2026 02:15:07 +0000
Message-ID: <608779.patch.9dab1e8b3dc9@nixpkgs.nixlore.dev>
In-Reply-To: <608779@nixpkgs.nixlore.dev>
References: <608779@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608779/commits/9dab1e8b3dc9f17b42a97e86e9581df0a3a321b5
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/Drackrath/Aurelia/releases/tag/v0.8.0
Diff: https://github.com/Drackrath/Aurelia/compare/v0.7.1...v0.8.0
---
 pkgs/by-name/au/aurelia/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/au/aurelia/package.nix b/pkgs/by-name/au/aurelia/package.nix
index 04a355c84fbc..b8451fe98c8b 100644
--- a/pkgs/by-name/au/aurelia/package.nix
+++ b/pkgs/by-name/au/aurelia/package.nix
@@ -16,7 +16,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "aurelia";
-  version = "0.7.1";
+  version = "0.8.0";
 
   __structuredAttrs = true;
 
@@ -24,7 +24,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Drackrath";
     repo = "Aurelia";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-GJCpr9r+SrD5hQLT8yOxMLg2v8ECw7zzErvtY7USbeA=";
+    hash = "sha256-SEHQO7EqYQdM3NuMuUzxS8XHacBnS64tx71s1RyLYOg=";
   };
 
   nativeBuildInputs = [ pkg-config ];
@@ -36,7 +36,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
     zstd
   ];
 
-  cargoHash = "sha256-uB1Ht2D0YVc0+gcKT/npxUioup1R/yeUrZg4/MnI54w=";
+  cargoHash = "sha256-hqYKNlPEdmZtJRK258Gg7vc2F01q5O6kMZOkJ0fTXbQ=";
 
   nativeCheckInputs = [
     cacert
