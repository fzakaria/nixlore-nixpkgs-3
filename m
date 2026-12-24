From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] azure-sdk-for-cpp.core: 1.16.3 -> 1.16.5
Date: Thu, 24 Dec 2026 09:42:27 +0000
Message-ID: <606832.patch.3a2858decb3d@nixpkgs.nixlore.dev>
In-Reply-To: <606832@nixpkgs.nixlore.dev>
References: <606832@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606832/commits/3a2858decb3dc71322b31f3d95982514792a3f3c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261224094227.lyiJXIUMb_m729kY7IJp_djVJEzVLgGkBTjn5OG4CQs@z>

(cherry picked from commit 7389157af83b370dfd159cf3dcb9b097fedf53ac)
---
 pkgs/development/libraries/azure-sdk-for-cpp/core.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
index d986815ceef3..5af680361043 100644
--- a/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
+++ b/pkgs/development/libraries/azure-sdk-for-cpp/core.nix
@@ -10,7 +10,7 @@
 }:
 stdenv.mkDerivation (finalAttrs: {
   pname = "azure-sdk-for-cpp-core";
-  version = "1.16.3";
+  version = "1.16.5";
   outputs = [
     "out"
     "dev"
@@ -20,7 +20,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "Azure";
     repo = "azure-sdk-for-cpp";
     tag = "azure-core_${finalAttrs.version}";
-    hash = "sha256-1OLyTwjfSunwvDMbMTNw0w8txhJxXthtAVeFf7abrIs=";
+    hash = "sha256-BlbK2pMQKT+kF/7Ecwu9VeC+uEhvrGfRuzR+OSttWrk=";
   };
   sourceRoot = "${finalAttrs.src.name}/sdk/core/azure-core";
 
