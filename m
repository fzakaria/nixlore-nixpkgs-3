From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] prometheus: 3.16.0 -> 3.17.0
Date: Sun, 20 Dec 2026 01:39:46 +0000
Message-ID: <604895.patch.22ea3ff2252d@nixpkgs.nixlore.dev>
In-Reply-To: <604895@nixpkgs.nixlore.dev>
References: <604895@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604895/commits/22ea3ff2252d7e58d41e8d7c4f6626fcdb69346b
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/pr/prometheus/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/pr/prometheus/package.nix b/pkgs/by-name/pr/prometheus/package.nix
index c8ff9206ab9f..4d84d4df65e3 100644
--- a/pkgs/by-name/pr/prometheus/package.nix
+++ b/pkgs/by-name/pr/prometheus/package.nix
@@ -38,7 +38,7 @@
 }:
 
 let
-  version = "3.16.0";
+  version = "3.17.0";
 
   pname = "prometheus";
 
@@ -46,7 +46,7 @@ let
     owner = "prometheus";
     repo = "prometheus";
     tag = "v${version}";
-    hash = "sha256-vkFloS1cfC3EtqT0Ta0C5SeOqcNxRyYDKtjLPU3YPT8=";
+    hash = "sha256-6KyUny1k7G5vadkgODoaPEQAymTx6L6ajCTNI0rxhDo=";
   };
 
   assets = stdenv.mkDerivation (finalAssetsAttrs: {
@@ -65,7 +65,7 @@ let
       inherit (finalAssetsAttrs) pname version src;
       pnpm = pnpm_11;
       fetcherVersion = 4;
-      hash = "sha256-39gQDCdBq4QtEEBpZvF4h9AyQduS4lq0tgKLYe+pNUc=";
+      hash = "sha256-j6yZAYdsK76am/kwjNle+erlCREWc/K78b0i7RC+N1Y=";
     };
 
     nativeBuildInputs = [
@@ -113,7 +113,7 @@ buildGoModule (finalAttrs: {
     src
     ;
 
-  vendorHash = "sha256-IX7dR1SS/gPTHZ3WJQraMt35SONizf1ZRb8FIk401Ok=";
+  vendorHash = "sha256-YSsjTr/wTtbACROdhjSXXgXI8Z1KykUfu3A/9Zfeh0c=";
 
   proxyVendor = true;
 
