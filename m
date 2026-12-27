From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] luau: 0.750 -> 0.751
Date: Sun, 27 Dec 2026 08:35:07 +0000
Message-ID: <607959.patch.68b6466cca0c@nixpkgs.nixlore.dev>
In-Reply-To: <607959@nixpkgs.nixlore.dev>
References: <607959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607959/commits/68b6466cca0ce9200fa4d6454a5bce522c1894b3
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/lu/luau/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/lu/luau/package.nix b/pkgs/by-name/lu/luau/package.nix
index 0492bd6a3bd9..af10890c3553 100644
--- a/pkgs/by-name/lu/luau/package.nix
+++ b/pkgs/by-name/lu/luau/package.nix
@@ -10,13 +10,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "luau";
-  version = "0.750";
+  version = "0.751";
 
   src = fetchFromGitHub {
     owner = "luau-lang";
     repo = "luau";
     tag = finalAttrs.version;
-    hash = "sha256-hs54BKP9SYs/04QJNlaHGBx88kpLeWCY74eZF+phBLA=";
+    hash = "sha256-DxXIF5553e9wEQTABzwKVdsSPFC5INTsoDkWNf6If8s=";
   };
 
   __structuredAttrs = true;
