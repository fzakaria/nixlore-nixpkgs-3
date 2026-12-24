From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niri-sidebar: 0.4.0 -> 0.5.0
Date: Thu, 24 Dec 2026 11:43:12 +0000
Message-ID: <606867.patch.87bb667cfef7@nixpkgs.nixlore.dev>
In-Reply-To: <606867@nixpkgs.nixlore.dev>
References: <606867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606867/commits/87bb667cfef70e2a2baab3b75ff7e07b75b00b07
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/ni/niri-sidebar/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/niri-sidebar/package.nix b/pkgs/by-name/ni/niri-sidebar/package.nix
index 014e01cef36c..6b70d1df4df0 100644
--- a/pkgs/by-name/ni/niri-sidebar/package.nix
+++ b/pkgs/by-name/ni/niri-sidebar/package.nix
@@ -5,7 +5,7 @@
 }:
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "niri-sidebar";
-  version = "0.4.0";
+  version = "0.5.0";
 
   __structuredAttrs = true;
 
@@ -13,10 +13,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "Vigintillionn";
     repo = "niri-sidebar";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-MYP1ZiwV9+yJhl0zpuri6NQkQHlaYZjGBhXpZEaPZyI=";
+    hash = "sha256-sOGbJUTzZrfCYWT0Rae0HIuPt1i2UaAhZBiV+jI1HVI=";
   };
 
-  cargoHash = "sha256-zZlfwAxWE1ZZy6k7QoBOamCGigGShd89sD27vfvgR00=";
+  cargoHash = "sha256-rM4FJx4Hbb3TpJYOoBDuCyiGQ1yXqWWTsVeT56uu9Aw=";
 
   meta = {
     description = "Lightweight, external sidebar manager for the Niri window manager";
