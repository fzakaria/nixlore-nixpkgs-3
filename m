From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] meshstack-cli: 0.12.0 -> 0.13.0
Date: Tue, 15 Dec 2026 05:35:06 +0000
Message-ID: <602638.patch.3d3f538d85e4@nixpkgs.nixlore.dev>
In-Reply-To: <602638@nixpkgs.nixlore.dev>
References: <602638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602638/commits/3d3f538d85e4d053beb17f198e71e3237cf3817c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/me/meshstack-cli/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/me/meshstack-cli/package.nix b/pkgs/by-name/me/meshstack-cli/package.nix
index 7713a79b353b..71bd58393858 100644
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
