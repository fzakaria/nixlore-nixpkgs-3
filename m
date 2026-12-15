From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] gams: 54.7.0 -> 55.2.0
Date: Tue, 15 Dec 2026 04:36:45 +0000
Message-ID: <602630.patch.ba855ee70e17@nixpkgs.nixlore.dev>
In-Reply-To: <602630@nixpkgs.nixlore.dev>
References: <602630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602630/commits/ba855ee70e17b432504200ece1e4b8a7efd2032b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ga/gams/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/ga/gams/package.nix b/pkgs/by-name/ga/gams/package.nix
index 88e6ab58f2bf..05c43e4891c8 100644
--- a/pkgs/by-name/ga/gams/package.nix
+++ b/pkgs/by-name/ga/gams/package.nix
@@ -9,11 +9,11 @@
 }:
 
 stdenv.mkDerivation (finalAttrs: {
-  version = "54.7.0";
+  version = "55.2.0";
   pname = "gams";
   src = fetchurl {
     url = "https://d37drm4t2jghv5.cloudfront.net/distributions/${finalAttrs.version}/linux/linux_x64_64_sfx.exe";
-    hash = "sha256-nLt8EdoLzlGCXD5nmFuxSSFKekFcjELCxjmgkZobS9I=";
+    hash = "sha256-VL36qbbNsZU5cfN08NHnz5TUlqLt5/iG4YEUtO2MhSw=";
   };
 
   strictDeps = true;
