From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] linuxPackages.odp-dpdk: 1.51.0.0_DPDK_24.11 -> 1.52.0.0_DPDK_24.11
Date: Sat, 21 Nov 2026 12:32:05 +0000
Message-ID: <591265.patch.5e0c4b6236cc@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/5e0c4b6236cc9f6d186dc82c10e41a2b83f58578
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/od/odp-dpdk/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/od/odp-dpdk/package.nix b/pkgs/by-name/od/odp-dpdk/package.nix
index c11143fa6c1f..2d6052f9554d 100644
--- a/pkgs/by-name/od/odp-dpdk/package.nix
+++ b/pkgs/by-name/od/odp-dpdk/package.nix
@@ -22,7 +22,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "odp-dpdk";
-  version = "1.51.0.0_DPDK_24.11";
+  version = "1.52.0.0_DPDK_24.11";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -31,7 +31,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "OpenDataPlane";
     repo = "odp-dpdk";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-L6lF8VaycAz7PcFArAgLhI8+sc0jnAHY3gum/uDIYz4=";
+    hash = "sha256-9oOK149X4CGwaqhC107tAR3cg7LX72whcFDd/ZU+8JY=";
   };
 
   # fix build w/ glibc-2.44
