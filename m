From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rmpd: 0.19.1 -> 0.22.1
Date: Mon, 21 Dec 2026 18:24:20 +0000
Message-ID: <605636.patch.c705f3f7211b@nixpkgs.nixlore.dev>
In-Reply-To: <605636@nixpkgs.nixlore.dev>
References: <605636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605636/commits/c705f3f7211b36c57e8c94d461cef20aea279d0e
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 18e0b06a68a9f1589e46fabde27cd2a291f8f049)
---
 pkgs/by-name/rm/rmpd/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/rm/rmpd/package.nix b/pkgs/by-name/rm/rmpd/package.nix
index 67ad58575dac..4f9cfc2e84d8 100644
--- a/pkgs/by-name/rm/rmpd/package.nix
+++ b/pkgs/by-name/rm/rmpd/package.nix
@@ -15,17 +15,17 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rmpd";
-  version = "0.19.1";
+  version = "0.22.1";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "M0Rf30";
     repo = "rmpd";
     tag = finalAttrs.version;
-    hash = "sha256-n6miRQCFYNibBJoAI70QC/6Z1JHxCxkACXW3X5utte8=";
+    hash = "sha256-DJeGr4xp9nZL7tfBQfO5GqzmnXwBE+lzgA1rIlPkT40=";
   };
 
-  cargoHash = "sha256-F4SBRpkA+QfOcBnoBvdb7vGynvxzS5X3q7IUVOkhndY=";
+  cargoHash = "sha256-ZfJ/iudpWwCZB77m3Zjb0EVJTUQNfNSud/ndWTMBfr8=";
 
   postPatch = ''
     rm .cargo/config.toml
