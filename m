From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] libnsgif: 1.0.0 -> 1.0.1
Date: Tue, 29 Dec 2026 01:35:27 +0000
Message-ID: <608768.patch.c0f1b0533ced@nixpkgs.nixlore.dev>
In-Reply-To: <608768@nixpkgs.nixlore.dev>
References: <608768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608768/commits/c0f1b0533ced6cee2bcf4ed447491d1397d9d5bf
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/li/libnsgif/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/li/libnsgif/package.nix b/pkgs/by-name/li/libnsgif/package.nix
index 83697f756ec8..8e6d3561e804 100644
--- a/pkgs/by-name/li/libnsgif/package.nix
+++ b/pkgs/by-name/li/libnsgif/package.nix
@@ -9,11 +9,11 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "libnsgif";
-  version = "1.0.0";
+  version = "1.0.1";
 
   src = fetchurl {
     url = "https://download.netsurf-browser.org/libs/releases/libnsgif-${finalAttrs.version}-src.tar.gz";
-    hash = "sha256-YBTIQvYUVNL1oPgkPXqNe96bfaPM/cotNGx8CyxMBhs=";
+    hash = "sha256-emqEUeK0ihP84tEcB0ghgI919izRqZsPt81zlJZnJeM=";
   };
 
   depsBuildBuild = [ buildPackages.stdenv.cc ];
