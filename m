From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] md-tui: 0.12.0 -> 0.13.0
Date: Mon, 21 Dec 2026 18:28:52 +0000
Message-ID: <605640.patch.fe6ab61c2669@nixpkgs.nixlore.dev>
In-Reply-To: <605640@nixpkgs.nixlore.dev>
References: <605640@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605640/commits/fe6ab61c2669b37819775ec5ce96e8d57dd59948
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henriklovhaug/md-tui/compare/v0.12.0...v0.13.0

Changelog: https://github.com/henriklovhaug/md-tui/blob/refs/tags/v0.13.0/CHANGELOG.md
---
 pkgs/by-name/md/md-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/md-tui/package.nix b/pkgs/by-name/md/md-tui/package.nix
index d0410159c5cb..3020d54aef7f 100644
--- a/pkgs/by-name/md/md-tui/package.nix
+++ b/pkgs/by-name/md/md-tui/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "md-tui";
-  version = "0.12.0";
+  version = "0.13.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "henriklovhaug";
     repo = "md-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-SXSsMdOkSQZYJEfdNWkXvwP3U6+GpfHF6TX29hqsc8M=";
+    hash = "sha256-aO0OGzHmOf3xRcU3m2nVxie1AdrOHAiJpVjt9tm8sbo=";
   };
 
-  cargoHash = "sha256-TvBWJKbz/a0xim9SKeavZ8D24CmhQ6cm5svu9hDlVGM=";
+  cargoHash = "sha256-emCLnd+pZFTQbEgA8qceC1zfo1RUt5EXjbo6yE+uhj4=";
 
   nativeBuildInputs = [ pkg-config ];
 
