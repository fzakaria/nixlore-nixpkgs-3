From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] hayabusa-sec: 4.5.1 -> 4.7.0
Date: Fri, 18 Dec 2026 07:49:07 +0000
Message-ID: <604091.patch.4a621e4064d1@nixpkgs.nixlore.dev>
In-Reply-To: <604091@nixpkgs.nixlore.dev>
References: <604091@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604091/commits/4a621e4064d1a0b3f7a53714eeeb66c6dc03184d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ha/hayabusa-sec/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ha/hayabusa-sec/package.nix b/pkgs/by-name/ha/hayabusa-sec/package.nix
index 5a41583e79bb..36a65a9c2883 100644
--- a/pkgs/by-name/ha/hayabusa-sec/package.nix
+++ b/pkgs/by-name/ha/hayabusa-sec/package.nix
@@ -12,18 +12,18 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "hayabusa-sec";
-  version = "4.5.1";
+  version = "4.7.0";
 
   src = fetchFromGitHub {
     owner = "Yamato-Security";
     repo = "hayabusa";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-6TKIBdAmWL1hYMDKn7Xfg5kG2VOz9c2X5VtAPUkGonE=";
+    hash = "sha256-O7oBNxV06X30LGipZlUzozr9KuT+sbN7ShO693sf8hg=";
     # Include the hayabusa-rules
     fetchSubmodules = true;
   };
 
-  cargoHash = "sha256-dC7YE/7brf4BsQZtBT7jtfzySOnbkej/W53/QLzwMXA=";
+  cargoHash = "sha256-1HNO7p4n+ZjDObTjYzoLRTxDA+aolwZvIPkAjdHnBd0=";
 
   nativeBuildInputs = [
     makeWrapper
