From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] docker-sbx: 0.56.0 -> 0.57.0
Date: Thu, 24 Dec 2026 04:56:58 +0000
Message-ID: <606777.patch.489dbf9a8f76@nixpkgs.nixlore.dev>
In-Reply-To: <606777@nixpkgs.nixlore.dev>
References: <606777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606777/commits/489dbf9a8f76070e4758edd2fd0f471f146dd6cc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/do/docker-sbx/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/do/docker-sbx/package.nix b/pkgs/by-name/do/docker-sbx/package.nix
index 48fc42752894..d21344cf67fe 100644
--- a/pkgs/by-name/do/docker-sbx/package.nix
+++ b/pkgs/by-name/do/docker-sbx/package.nix
@@ -15,9 +15,9 @@
 }:
 let
   hashes = {
-    "x86_64-linux" = "sha256-T64uBRevgyuaICyh0m+lkpLuWL4xJVnMmyIl4ptFXtg=";
-    "aarch64-linux" = "sha256-pNS9c/VDtOGjGATzxIVpxRMRrr7slOtyCW2Y/Gj/aYU=";
-    "aarch64-darwin" = "sha256-oSDLkoT6CLAVG/GyX+bvm63u0+Q/MFHCjjUW55vy+6Q=";
+    "x86_64-linux" = "sha256-EV/4uo0S1fq3ToIZHKISGayzTyA2dMEfbu9x7XRcYIk=";
+    "aarch64-linux" = "sha256-HeVKOwvrZasAMFuZWsESVeUPm3YaI+5ULxjpcxlXXhw=";
+    "aarch64-darwin" = "sha256-XbffDY2Y/+Ve2FOMI1HHP6n6epQfztWOlDJefysQmVQ=";
   };
   platformName = {
     "x86_64-linux" = "linux-amd64";
@@ -27,7 +27,7 @@ let
 in
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "docker-sbx";
-  version = "0.56.0";
+  version = "0.57.0";
   src =
     let
       throwPlat = throw "Unsupported platform ${stdenvNoCC.hostPlatform.system}";
