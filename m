From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] diffedit3: 0.6.1 -> 0.6.2
Date: Thu, 31 Dec 2026 00:33:10 +0000
Message-ID: <609639.patch.8db5e3357ef8@nixpkgs.nixlore.dev>
In-Reply-To: <609639@nixpkgs.nixlore.dev>
References: <609639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609639/commits/8db5e3357ef8393915b81e8a83527c5cf3877407
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/di/diffedit3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/di/diffedit3/package.nix b/pkgs/by-name/di/diffedit3/package.nix
index 95eba3db3711..76b55f5efb36 100644
--- a/pkgs/by-name/di/diffedit3/package.nix
+++ b/pkgs/by-name/di/diffedit3/package.nix
@@ -9,14 +9,14 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "diffedit3";
-  version = "0.6.1";
+  version = "0.6.2";
 
   src = fetchCrate {
     inherit (finalAttrs) pname version;
-    hash = "sha256-tlrP97XMAAnk5H5wTHPsP1DMSmDqV9wJp1n+22jUtnM=";
+    hash = "sha256-WhwnZ0ZQW/ipyR4d8Gnwgbk7OnVWprsWABjH2Bc2His=";
   };
 
-  cargoHash = "sha256-Hv3T0pxNUwp7No5tmFopMGjNdxfje4gRODj3B7sDVcg=";
+  cargoHash = "sha256-geiBmVIQdEdIaC7eIJgf3KiDHD4OgsV6I3yQnR3PrbY=";
 
   passthru = {
     updateScript = nix-update-script { };
