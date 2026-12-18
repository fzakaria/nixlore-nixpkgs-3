From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/2] meshstack-cli: 0.12.0 -> 0.13.0
Date: Fri, 18 Dec 2026 10:44:29 +0000
Message-ID: <604147.patch.323dc8e2331c@nixpkgs.nixlore.dev>
In-Reply-To: <604147@nixpkgs.nixlore.dev>
References: <604147@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604147/commits/323dc8e2331ccd42fba605dc4e94f17f0345555f
X-GitHub-Login: grubmeshi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 3d3f538d85e4d053beb17f198e71e3237cf3817c)
---
 pkgs/by-name/me/meshstack-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
index 5cd30e98dc6e..17e3cc556140 100644
--- a/pkgs/by-name/me/meshstack-cli/package.nix
+++ b/pkgs/by-name/me/meshstack-cli/package.nix
@@ -10,7 +10,7 @@
 
 buildGoModule (finalAttrs: {
   pname = "meshstack-cli";
-  version = "0.12.0";
+  version = "0.13.0";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ buildGoModule (finalAttrs: {
     owner = "meshcloud";
     repo = "meshstack-cli";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-TIO3fdUWfc9ZTgCQ7+9X2/fkGjlLelAfgXd5+iofVDQ=";
+    hash = "sha256-lVqDDaqsYjLx4k/OyJ9JXSq4HdTS9XEzYd70sxaJ/Dg=";
   };
 
-  vendorHash = "sha256-ysQOO0vh9bzdao70d1QGO9Dh7R9FHYmrTolJ4qjz6mo=";
+  vendorHash = "sha256-2jv9Uhmkoq5u1kR/bTZp7mVWfKs5EcCf3jNp6ONPmMo=";
 
   # docs/demo is a fake meshStack for the demo recording, not part of the CLI.
   excludedPackages = [ "docs/demo" ];
