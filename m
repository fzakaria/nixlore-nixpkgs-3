From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] _010editor: 17.0.1 -> 17.0.3
Date: Mon, 14 Dec 2026 07:36:36 +0000
Message-ID: <602230.patch.7d0cf095627e@nixpkgs.nixlore.dev>
In-Reply-To: <602230@nixpkgs.nixlore.dev>
References: <602230@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602230/commits/7d0cf095627e23b7a86fc62bae1c958dc54394cb
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 9a7a30669ee077fc453e289f912cac8527be26a4)
---
 pkgs/by-name/_0/_010editor/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/_0/_010editor/package.nix b/pkgs/by-name/_0/_010editor/package.nix
index 1855136336ca..91349689a1ce 100644
--- a/pkgs/by-name/_0/_010editor/package.nix
+++ b/pkgs/by-name/_0/_010editor/package.nix
@@ -16,7 +16,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "010editor";
-  version = "17.0.1";
+  version = "17.0.3";
 
   src = finalAttrs.passthru.srcs.${stdenv.hostPlatform.system};
 
@@ -88,12 +88,12 @@ stdenv.mkDerivation (finalAttrs: {
   passthru.srcs = {
     x86_64-linux = fetchzip {
       url = "https://download.sweetscape.com/010EditorLinux64Installer${finalAttrs.version}.tar.gz";
-      hash = "sha256-eJvgw4+ItCYC4unu5C3khi4zrsKuOoEkS4oOCv6uU9w=";
+      hash = "sha256-mY8yBfmTDTXZ771wHvo9JDNVv/emxDa1zqJyOnHQwZo=";
     };
 
     aarch64-darwin = fetchurl {
       url = "https://download.sweetscape.com/010EditorMacARM64Installer${finalAttrs.version}.dmg";
-      hash = "sha256-YUTKyDpvTFq4GpOR8gdIBORyCYpoaSXeetIIW/R6fIo=";
+      hash = "sha256-LiRdqYGNUjt0BVz5VMvSkefFT806UE1Hb4XL+A8WOno=";
     };
   };
 
