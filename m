From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] buildbox: 1.4.32 -> 1.4.34
Date: Mon, 21 Dec 2026 15:45:10 +0000
Message-ID: <605588.patch.57ce53a766f5@nixpkgs.nixlore.dev>
In-Reply-To: <605588@nixpkgs.nixlore.dev>
References: <605588@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605588/commits/57ce53a766f584f56b6a5fa77064d7df929e4487
X-GitHub-Login: shymega
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 128f6723d545d1283f61b4a1cbecad6b0fc79986)
---
 pkgs/by-name/bu/buildbox/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/bu/buildbox/package.nix b/pkgs/by-name/bu/buildbox/package.nix
index 47ae394c6513..d975c71f6997 100644
--- a/pkgs/by-name/bu/buildbox/package.nix
+++ b/pkgs/by-name/bu/buildbox/package.nix
@@ -23,13 +23,13 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "buildbox";
-  version = "1.4.32";
+  version = "1.4.34";
 
   src = fetchFromGitLab {
     owner = "BuildGrid";
     repo = "buildbox/buildbox";
     tag = finalAttrs.version;
-    hash = "sha256-ZcyWIj3nPxzkXVBAgx8g5BHw2sO7DqFUQuGrXe05NWg=";
+    hash = "sha256-J6qiSQIGvE8pFW7Sq0PgtOQMuvkVNiBXbVtw2q03byI=";
   };
 
   nativeBuildInputs = [
