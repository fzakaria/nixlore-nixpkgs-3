From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md-tui: 0.13.0 -> 0.13.1
Date: Mon, 28 Dec 2026 13:39:21 +0000
Message-ID: <608494.patch.cda8a844360a@nixpkgs.nixlore.dev>
In-Reply-To: <608494@nixpkgs.nixlore.dev>
References: <608494@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608494/commits/cda8a844360add9c974be78c7bb5f010a88ed7d3
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henriklovhaug/md-tui/compare/v0.13.0...v0.13.1

Changelog: https://github.com/henriklovhaug/md-tui/blob/refs/tags/v0.13.1/CHANGELOG.md
---
 pkgs/by-name/md/md-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/md-tui/package.nix b/pkgs/by-name/md/md-tui/package.nix
index 3020d54aef7f..84caefcb818c 100644
--- a/pkgs/by-name/md/md-tui/package.nix
+++ b/pkgs/by-name/md/md-tui/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "md-tui";
-  version = "0.13.0";
+  version = "0.13.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "henriklovhaug";
     repo = "md-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-aO0OGzHmOf3xRcU3m2nVxie1AdrOHAiJpVjt9tm8sbo=";
+    hash = "sha256-ptYo3Druco07i0ozn0efGoE41DAATdTPldAmy15VnQ8=";
   };
 
-  cargoHash = "sha256-emCLnd+pZFTQbEgA8qceC1zfo1RUt5EXjbo6yE+uhj4=";
+  cargoHash = "sha256-OB3VxDP3izQOirUGGr/DLMS1jVrJ1l308chkva+0Q4Y=";
 
   nativeBuildInputs = [ pkg-config ];
 
