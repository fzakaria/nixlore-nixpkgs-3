From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 004/100] md-tui: 0.13.1 -> 0.13.2
Date: Sat, 02 Jan 2027 14:10:26 +0000
Message-ID: <610635.patch.c9f2bd2f0f25@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/c9f2bd2f0f25b1dd539df049a6cdc39bb9050c57
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/henriklovhaug/md-tui/compare/v0.13.1...v0.13.2

Changelog: https://github.com/henriklovhaug/md-tui/blob/refs/tags/v0.13.2/CHANGELOG.md
---
 pkgs/by-name/md/md-tui/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/md/md-tui/package.nix b/pkgs/by-name/md/md-tui/package.nix
index 84caefcb818c..163eed27d9b2 100644
--- a/pkgs/by-name/md/md-tui/package.nix
+++ b/pkgs/by-name/md/md-tui/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "md-tui";
-  version = "0.13.1";
+  version = "0.13.2";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "henriklovhaug";
     repo = "md-tui";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ptYo3Druco07i0ozn0efGoE41DAATdTPldAmy15VnQ8=";
+    hash = "sha256-LxEzmLs37YqyvMmT3Z4N6Yz2KeXr+QmNaPgYMDxd40M=";
   };
 
-  cargoHash = "sha256-OB3VxDP3izQOirUGGr/DLMS1jVrJ1l308chkva+0Q4Y=";
+  cargoHash = "sha256-VrbOn88PNe1pmA2mqSBtFobgI+m73KRQ+jVU/sEKJNM=";
 
   nativeBuildInputs = [ pkg-config ];
 
