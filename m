From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] xray-rules-dat: 26.11.9 -> 26.12.22
Date: Thu, 31 Dec 2026 02:45:16 +0000
Message-ID: <609687.patch.cd1e8148c130@nixpkgs.nixlore.dev>
In-Reply-To: <609687@nixpkgs.nixlore.dev>
References: <609687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609687/commits/cd1e8148c1306eb662112a263d6b6fcd47aebc20
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/xr/xray-rules-dat/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/xr/xray-rules-dat/package.nix b/pkgs/by-name/xr/xray-rules-dat/package.nix
index f001b4c7c2d1..d0b26540cbe4 100644
--- a/pkgs/by-name/xr/xray-rules-dat/package.nix
+++ b/pkgs/by-name/xr/xray-rules-dat/package.nix
@@ -7,7 +7,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "xray-rules-dat";
-  version = "26.11.9";
+  version = "26.12.22";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -16,7 +16,7 @@ stdenvNoCC.mkDerivation (finalAttrs: {
     # We cannot use Xray-rules-dat releases directly because they are only kept for 7 days.
     # The architecture doesn't matter since we only use geoip.dat and geosite.dat, so the smallest bundle is chosen.
     url = "https://github.com/XTLS/Xray-core/releases/download/v${finalAttrs.version}/Xray-openbsd-arm64-v8a.zip";
-    hash = "sha256-4HJt0q0bDWJCvY790gHwp2QFDs9xKJLxzXoVEH2pvwA=";
+    hash = "sha256-cphA9kbTyPptgQLAlPG5KMOCzdS71Myof7HdkY7qrds=";
     stripRoot = false;
   };
 
