From: "Defelo" <mail@defelo.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] radicle-desktop: 0.20.0 -> 0.21.0
Date: Thu, 24 Dec 2026 10:29:13 +0000
Message-ID: <606842.patch.c33b3a98274e@nixpkgs.nixlore.dev>
In-Reply-To: <606842@nixpkgs.nixlore.dev>
References: <606842@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606842/commits/c33b3a98274edeefb779e7ef568eeab0cf1adc2d
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://radicle.network/nodes/seed.radicle.dev/rad:z4V1sjrXqjvFdnCUbxPFqd5p4DtH5/tree/desktop/CHANGELOG.md
---
 pkgs/by-name/ra/radicle-desktop/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/ra/radicle-desktop/package.nix b/pkgs/by-name/ra/radicle-desktop/package.nix
index c2206b036489..434574c3cb22 100644
--- a/pkgs/by-name/ra/radicle-desktop/package.nix
+++ b/pkgs/by-name/ra/radicle-desktop/package.nix
@@ -28,7 +28,7 @@
 
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "radicle-desktop";
-  version = "0.20.0";
+  version = "0.21.0";
 
   __structuredAttrs = true;
 
@@ -49,7 +49,7 @@ rustPlatform.buildRustPackage (finalAttrs: {
       git -C $out rev-parse --short HEAD > $out/.git_head
       rm -rf $out/.git
     '';
-    hash = "sha256-Ir091WAyqsZdYMqx6aGsc4XP3nCoDmNkoQ1FVhnNNSA=";
+    hash = "sha256-lBl8UiwNvspj/QiNU1DESPsFBrFAUUqtN26+6WBwF7E=";
   };
 
   postPatch = ''
@@ -65,10 +65,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
 
   npmDeps = fetchNpmDeps {
     inherit (finalAttrs) src;
-    hash = "sha256-8dJYWm/UPp8YusejRzbrK4F8Fngt0J3ConNsy1Tlu5U=";
+    hash = "sha256-XjLqOWF+ZCOG+s7VuPXZwHyy9RYhIYo2/K64rJ8gM3o=";
   };
 
-  cargoHash = "sha256-25XlymGBeOFzVMQi7yeVf/cf8ms06Rtn1Co49Ck7Sw0=";
+  cargoHash = "sha256-8wCeeNnkOzlYzItHRUbrVce3Zf9GfNvqh9nGDnWZ/NU=";
 
   cargoRoot = "desktop";
   buildAndTestSubdir = "desktop";
