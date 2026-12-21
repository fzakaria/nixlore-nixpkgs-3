From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] codediff-watcher: 0.38.0 -> 0.52.0
Date: Mon, 21 Dec 2026 23:40:29 +0000
Message-ID: <605767.patch.8ab6cd89b963@nixpkgs.nixlore.dev>
In-Reply-To: <605767@nixpkgs.nixlore.dev>
References: <605767@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605767/commits/8ab6cd89b963e58118debb564ca786431582aee0
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 7aef680b3e52bb4f3ddfb1c3caf30b0a239866b7)
---
 pkgs/by-name/co/codediff-watcher/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/co/codediff-watcher/package.nix b/pkgs/by-name/co/codediff-watcher/package.nix
index 25c2e2c4864f..dda8c46796e5 100644
--- a/pkgs/by-name/co/codediff-watcher/package.nix
+++ b/pkgs/by-name/co/codediff-watcher/package.nix
@@ -9,7 +9,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "codediff-watcher";
-  version = "0.38.0";
+  version = "0.52.0";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "esmuellert";
     repo = "codediff";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-iq8rbxQVukKWTOhCay6DYTOVaM15jfjCgnQPWsSSLZg=";
+    hash = "sha256-65ngohbR1TSemi6g2/qHt0Ehw8H82SQmvJpsnu0CI+Y=";
   };
 
-  cargoHash = "sha256-x2ltW6p670LpMn9hMv8V8xLrD+l7WlQmrZsp2rkOsXk=";
+  cargoHash = "sha256-nKbKYgXhrNQL0U1N8ke0oSPd3dreHtfXzHRo34ZgI0g=";
 
   buildAndTestSubdir = "crates/watcher";
 
