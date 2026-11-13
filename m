From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fontc: 0.6.0 -> 3.0.0
Date: Fri, 13 Nov 2026 18:41:48 +0000
Message-ID: <587798.patch.3d63f9ad69c2@nixpkgs.nixlore.dev>
In-Reply-To: <587798@nixpkgs.nixlore.dev>
References: <587798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/587798/commits/3d63f9ad69c26aaea44774daceda82d4790ed6c0
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/fo/fontc/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/fo/fontc/package.nix b/pkgs/by-name/fo/fontc/package.nix
index 0ce9a14fa52d..73daf271f086 100644
--- a/pkgs/by-name/fo/fontc/package.nix
+++ b/pkgs/by-name/fo/fontc/package.nix
@@ -7,14 +7,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "fontc";
-  version = "0.6.0";
+  version = "3.0.0";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-TjbhVkhoIoyp6A33v/QVaNLoHxB5whT/gOlehQTUKxM=";
+    hash = "sha256-5Ifl7iB7k6ttRWGyWaz0mvWG3oLBu9X5ZZW3bFVkjRU=";
   };
 
-  cargoHash = "sha256-FLvEgIFgLE++59j5LeCRC4ptgRhAiDF7hani4Yh8kn0=";
+  cargoHash = "sha256-4tqJ86i6Iuz40ghvswiPasvK8JOzFpl1Sv1eaE4n5IY=";
 
   # skip `cargo test` because source code from crates.io doesn't include necessary resources for testing
   doCheck = false;
