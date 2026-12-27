From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] mprisence: 1.10.0 -> 1.10.1
Date: Sun, 27 Dec 2026 22:05:16 +0000
Message-ID: <608238.patch.501a068877b8@nixpkgs.nixlore.dev>
In-Reply-To: <608238@nixpkgs.nixlore.dev>
References: <608238@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608238/commits/501a068877b8c0726b902deee66d5123f2c8e93b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 0ed24b16d24007d64e8fe978b881a92fc776e1ed)
---
 pkgs/by-name/mp/mprisence/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mp/mprisence/package.nix b/pkgs/by-name/mp/mprisence/package.nix
index 4a2a3c1daeaf..17b7de8ab683 100644
--- a/pkgs/by-name/mp/mprisence/package.nix
+++ b/pkgs/by-name/mp/mprisence/package.nix
@@ -11,16 +11,16 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "mprisence";
-  version = "1.10.0";
+  version = "1.10.1";
 
   src = fetchFromGitHub {
     owner = "lazykern";
     repo = "mprisence";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ra7n2Fx5YnfmSL6o9zFpnw4vI+muygpYbj2L82pMP+A=";
+    hash = "sha256-M3HI5v9vjhpQTsjI/BcsZj/yBFa2TFOP9tQ8HG8499s=";
   };
 
-  cargoHash = "sha256-BpNPGlO/Ii6rsjOhBUIyMKRh0ElM0hwbhQVBlK8QCWA=";
+  cargoHash = "sha256-C6OzRbiZSTyC9F72BsEAItcpv8k3LreCi6OaI7clhg8=";
 
   # Required for some of the tests
   __darwinAllowLocalNetworking = true;
