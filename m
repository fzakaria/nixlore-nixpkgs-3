From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] solana-platform-tools_154: 1.54 -> 1.59
Date: Fri, 23 Oct 2026 08:57:26 +0000
Message-ID: <577722.patch.c70ce2201f32@nixpkgs.nixlore.dev>
In-Reply-To: <577722@nixpkgs.nixlore.dev>
References: <577722@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/577722/commits/c70ce2201f325d728a964582171b3c26c2cca99d
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/solana-platform-tools/package-versions.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/so/solana-platform-tools/package-versions.nix b/pkgs/by-name/so/solana-platform-tools/package-versions.nix
index d8d540750aef..4c3c68da2fd2 100644
--- a/pkgs/by-name/so/solana-platform-tools/package-versions.nix
+++ b/pkgs/by-name/so/solana-platform-tools/package-versions.nix
@@ -13,8 +13,8 @@
 let
   # https://github.com/anza-xyz/platform-tools/releases
   hashes = {
-    "1.54" = {
-      linux-x86_64 = "sha256-/MQWMcf3dWG/VBIhi/KXUB3M8DBeooDzOPCs4qq58x4=";
+    "1.59" = {
+      linux-x86_64 = "sha256-Y47EGmMgamEohb+oYix18XXwKjnRjzfnZbd7GfO9fgo=";
       linux-aarch64 = "sha256-9igS3Za2scjg4s9ncUaRLFjIPpXXYsMOiSMNZp+cLmo=";
       osx-x86_64 = "sha256-0ctxZYkgB9Ea1y/e0Wx2km5d+p/yhv49mZRAwa80p1g=";
       osx-aarch64 = "sha256-HIs69ehhThxFk5OpXFsZv7zI7ROCKhy1OfrmhHH5v7s=";
@@ -95,7 +95,7 @@ let
     });
 in
 {
-  solana-platform-tools_154 = mkPlatformTools "1.54";
+  solana-platform-tools_154 = mkPlatformTools "1.59";
   solana-platform-tools_157 = mkPlatformTools "1.57";
 
   solana-platform-tools_latest = mkPlatformTools "1.57";
