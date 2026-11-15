From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] misskey: 2026.11.0 -> 2026.12.0
Date: Sun, 15 Nov 2026 05:42:05 +0000
Message-ID: <588477.patch.7a37c9f2a9ba@nixpkgs.nixlore.dev>
In-Reply-To: <588477@nixpkgs.nixlore.dev>
References: <588477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/588477/commits/7a37c9f2a9baad298258406ada9c20fff416f210
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/by-name/mi/misskey/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/mi/misskey/package.nix b/pkgs/by-name/mi/misskey/package.nix
index c686ae4b253f..85804ac31397 100644
--- a/pkgs/by-name/mi/misskey/package.nix
+++ b/pkgs/by-name/mi/misskey/package.nix
@@ -22,7 +22,7 @@ let
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "misskey";
-  version = "2026.11.0";
+  version = "2026.12.0";
 
   strictDeps = true;
   __structuredAttrs = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "misskey-dev";
     repo = "misskey";
     tag = finalAttrs.version;
-    hash = "sha256-Pwsj4UeoA8J2TPwqYtGdfbggm0COsiPVNW4tQZF1dZE=";
+    hash = "sha256-/8bafn4VSkUn6DXT9ljYqv73SPoHLzYjJuDkfqRXIJc=";
     fetchSubmodules = true;
   };
 
@@ -53,7 +53,7 @@ stdenv.mkDerivation (finalAttrs: {
       ;
     inherit pnpm;
     fetcherVersion = 5;
-    hash = "sha256-zm25NWE+NaklRK/vc8Ti28QdDINqFp17MkT1uWuDF0M=";
+    hash = "sha256-yhU8oPhrT7KREJ/kKp7OgZVDOCogE+Vfkz1IIyNhfEI=";
   };
 
   # config.verify-deps-before-run during build time
