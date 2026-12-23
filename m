From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rust-parallel: 1.24.0 -> 1.25.1
Date: Wed, 23 Dec 2026 11:52:37 +0000
Message-ID: <606377.patch.61b8ed3e38e0@nixpkgs.nixlore.dev>
In-Reply-To: <606377@nixpkgs.nixlore.dev>
References: <606377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606377/commits/61b8ed3e38e0a51ebd4a52de6434d981936715a4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261223115237.YW-W6QpoNs7VhjwXMmCqusde3rSsp9ek_qq3j2lJUQU@z>

---
 pkgs/by-name/ru/rust-parallel/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rust-parallel/package.nix b/pkgs/by-name/ru/rust-parallel/package.nix
index 51d3fdd22986..058f2b84fb6d 100644
--- a/pkgs/by-name/ru/rust-parallel/package.nix
+++ b/pkgs/by-name/ru/rust-parallel/package.nix
@@ -9,7 +9,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rust-parallel";
-  version = "1.24.0";
+  version = "1.25.1";
 
   __structuredAttrs = true;
 
@@ -17,10 +17,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "aaronriekenberg";
     repo = "rust-parallel";
     rev = "v${finalAttrs.version}";
-    hash = "sha256-W0NW4+4mcDn8Z6fHjcaxmSM8kFLzGfyCLXhXYd5LRdE=";
+    hash = "sha256-2NfE7AF4RCQnyTPimus1r911lo7Jsetk/v4l3oD+rrg=";
   };
 
-  cargoHash = "sha256-DRGIzRectmZibUobnxP3yNq1fhldjXGHBfFkGzi5mwU=";
+  cargoHash = "sha256-28mcNBdGRzc+waNnSL350Nxska/rcEJyI13mkc/0hYY=";
 
   checkInputs = [ bashNonInteractive ];
 
