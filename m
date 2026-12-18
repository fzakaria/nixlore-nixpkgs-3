From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] meshstack-cli: 0.10.0 -> 0.12.0
Date: Fri, 18 Dec 2026 10:44:28 +0000
Message-ID: <604147.patch.ccfa4ac74016@nixpkgs.nixlore.dev>
In-Reply-To: <604147@nixpkgs.nixlore.dev>
References: <604147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604147/commits/ccfa4ac740168238adcd49d0eb7c23a4dcf4b988
X-GitHub-Login: grubmeshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 69d15f15065521547925d7e8b6046e8f55ed898e)
---
 pkgs/by-name/me/meshstack-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
index 5b129b8483c6..5cd30e98dc6e 100644
--- a/pkgs/by-name/me/meshstack-cli/package.nix
+++ b/pkgs/by-name/me/meshstack-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "meshstack-cli";
-  version = "0.10.0";
+  version = "0.12.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "meshcloud";
     repo = "meshstack-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-KB1cpph68gf+KbhmOCQgkF0E7vxCBZMbYUCbpru5vms=";
+    hash = "sha256-TIO3fdUWfc9ZTgCQ7+9X2/fkGjlLelAfgXd5+iofVDQ=";
   };
 
-  vendorHash = "sha256-BWGrfEfxYXvXbwiKBWGuvOkuNn+dSxvPGKKAQtw89JM=";
+  vendorHash = "sha256-ysQOO0vh9bzdao70d1QGO9Dh7R9FHYmrTolJ4qjz6mo=";
 
   # docs/demo is a fake meshStack for the demo recording, not part of the CLI.
   excludedPackages = [ "docs/demo" ];
