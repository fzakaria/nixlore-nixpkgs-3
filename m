From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] adrs: 0.15.0 -> 0.15.1
Date: Thu, 31 Dec 2026 19:50:47 +0000
Message-ID: <609932.patch.4d94d1807df9@nixpkgs.nixlore.dev>
In-Reply-To: <609932@nixpkgs.nixlore.dev>
References: <609932@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609932/commits/4d94d1807df910f01bd9d9963357802761b4c4ff
X-GitHub-Login: bratfizyk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ad/adrs/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ad/adrs/package.nix b/pkgs/by-name/ad/adrs/package.nix
index 5f60cd20121c..15cd0b7208cc 100644
--- a/pkgs/by-name/ad/adrs/package.nix
+++ b/pkgs/by-name/ad/adrs/package.nix
@@ -10,7 +10,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "adrs";
-  version = "0.15.0";
+  version = "0.15.1";
 
   __structuredAttrs = true;
 
@@ -18,10 +18,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "joshrotenberg";
     repo = "adrs";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-sxNPee+u7flYqNRHEOd0JNV7+UsEeZqofXiQch0ohx8=";
+    hash = "sha256-i1RDEANXrF2i1Y7QfZedZDmXtYbAs7f+NrIAC7LiSWw=";
   };
 
-  cargoHash = "sha256-LaojQe+6hEidCuII7irhh8iiXn2dLGtz4p6PeMputyE=";
+  cargoHash = "sha256-6WufxEnSZxf5M6MM9lgq2J3IZxzeh96tNbZX573I+X4=";
 
   nativeBuildInputs = [ pkg-config ];
 
