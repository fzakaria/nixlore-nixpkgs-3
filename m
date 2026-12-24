From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] rumdl: 0.4.2 -> 0.4.4
Date: Thu, 24 Dec 2026 05:53:15 +0000
Message-ID: <606790.patch.ce2ff1a14b87@nixpkgs.nixlore.dev>
In-Reply-To: <606790@nixpkgs.nixlore.dev>
References: <606790@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606790/commits/ce2ff1a14b87ffaf93b02c1d4a009ada6f602c34
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 59585745efc951a7ee9dda3d7c40ac7c64cbea7d)
---
 pkgs/by-name/ru/rumdl/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ru/rumdl/package.nix b/pkgs/by-name/ru/rumdl/package.nix
index 45df31b02935..50614b8d024c 100644
--- a/pkgs/by-name/ru/rumdl/package.nix
+++ b/pkgs/by-name/ru/rumdl/package.nix
@@ -13,7 +13,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "rumdl";
-  version = "0.4.2";
+  version = "0.4.4";
 
   __structuredAttrs = true;
 
@@ -21,10 +21,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "rvben";
     repo = "rumdl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-lo/Ib6s/aV+ys3j2xhvYyrXXRT9WuJcQ8sswm5goy04=";
+    hash = "sha256-iW8ryTXAGXNA1vwZC/g9ISH7Qo4sNd3giAnteVIwmA0=";
   };
 
-  cargoHash = "sha256-a8JbdafxFNvQ5IbQxOrlGm4cE+3iMzyMcs0kn+uz29I=";
+  cargoHash = "sha256-NMq9LDFZedofT3N//Sjkvpk78Ura9IdY22arDnFLx+o=";
 
   cargoBuildFlags = [
     "--bin=rumdl"
