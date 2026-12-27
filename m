From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libretro.swanstation: 0-unstable-2026-12-13 -> 0-unstable-2026-12-27
Date: Sun, 27 Dec 2026 01:56:10 +0000
Message-ID: <607852.patch.2ea5a3c675f2@nixpkgs.nixlore.dev>
In-Reply-To: <607852@nixpkgs.nixlore.dev>
References: <607852@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607852/commits/2ea5a3c675f2d9c9d58f3b77965e45f6644c3261
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libretroPackages/cores/swanstation.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
index a3015acfc5f0..9ff3d1a6ce07 100644
--- a/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
+++ b/pkgs/by-name/li/libretroPackages/cores/swanstation.nix
@@ -6,13 +6,13 @@
 }:
 mkLibretroCore {
   core = "swanstation";
-  version = "0-unstable-2026-12-13";
+  version = "0-unstable-2026-12-27";
 
   src = fetchFromGitHub {
     owner = "libretro";
     repo = "swanstation";
-    rev = "c79458aa0b1ec2b19705e4d1f2a9971db9b2590e";
-    hash = "sha256-/CB9/PHXuEaL/8iEXCXuU9zaxIq8UnErIts1YF6vNDc=";
+    rev = "523fd5c201880d8290c147841eaeeb5921ddb05c";
+    hash = "sha256-gBMFukmKRArjAQRmxa8untjEohrELLueIyhyId9iJZo=";
   };
 
   extraNativeBuildInputs = [ cmake ];
