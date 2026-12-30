From: "Adam C. Stephens" <adam@valkor.net>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] paseo: 0.22.4 -> 0.23.2
Date: Wed, 30 Dec 2026 19:57:26 +0000
Message-ID: <609555.patch.266017085b77@nixpkgs.nixlore.dev>
In-Reply-To: <609555@nixpkgs.nixlore.dev>
References: <609555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609555/commits/266017085b779cfe49a34e50a3f5fef828c55ea1
X-GitHub-Login: adamcstephens
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/getpaseo/paseo/compare/v0.22.4...v0.23.2

Changelog: https://github.com/getpaseo/paseo/blob/refs/tags/v0.23.2/CHANGELOG.md
---
 pkgs/by-name/pa/paseo/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/pa/paseo/package.nix b/pkgs/by-name/pa/paseo/package.nix
index 4facbcf423ba..7892f23992fd 100644
--- a/pkgs/by-name/pa/paseo/package.nix
+++ b/pkgs/by-name/pa/paseo/package.nix
@@ -14,7 +14,7 @@
 
 buildNpmPackage (finalAttrs: {
   pname = "paseo";
-  version = "0.22.4";
+  version = "0.23.2";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -23,13 +23,13 @@ buildNpmPackage (finalAttrs: {
     owner = "getpaseo";
     repo = "paseo";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-VAvPVEfpJxt+1iOPOGrpZCbGtD+1HdnvSl5Li3sTR3c=";
+    hash = "sha256-zWVibxqoNFmB2qrE+LRzcb/JHlO5qkfyBDjbjTF4AQw=";
   };
 
   nodejs = nodejs_26;
 
   npmDepsFetcherVersion = 2;
-  npmDepsHash = "sha256-aOguiIDlmPC1+qQ5M8bsI3ZKpRCo/G4eX9/FRwcQCBA=";
+  npmDepsHash = "sha256-PpmmLe2yIOEi50VavueDGnPzsPeJVquwjs4N9UT2KwE=";
 
   npmRebuildFlags = [ "--ignore-scripts" ];
 
