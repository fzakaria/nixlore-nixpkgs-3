From: "ilyamiro" <ilyamiro.work@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/35] ski: 0.7.16 -> 0.7.17
Date: Sat, 31 Oct 2026 20:47:17 +0000
Message-ID: <581531.patch.be78ea1bce19@nixpkgs.nixlore.dev>
In-Reply-To: <581531@nixpkgs.nixlore.dev>
References: <581531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/581531/commits/be78ea1bce19258c3dadb1ea748721a97046110e
X-GitHub-Login: ilyamiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261031204717.up2Tv5kwFZlpsUR6yQavuMiTSaCzJuRqU3G39zGTcTA@z>

---
 pkgs/by-name/sk/ski/package.nix | 8 +++++---
 1 file changed, 5 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/sk/ski/package.nix b/pkgs/by-name/sk/ski/package.nix
index 88ec139f71cf..52060339e426 100644
--- a/pkgs/by-name/sk/ski/package.nix
+++ b/pkgs/by-name/sk/ski/package.nix
@@ -10,6 +10,7 @@
   libxkbcommon,
   libx11,
   libxcursor,
+  libxfixes,
   libxi,
   libxrandr,
   vulkan-loader,
@@ -31,6 +32,7 @@ let
     libxkbcommon
     libx11
     libxcursor
+    libxfixes
     libxi
     libxrandr
     vulkan-loader
@@ -48,7 +50,7 @@ let
 in
 rustPlatform.buildRustPackage (finalAttrs: {
   pname = "ski";
-  version = "0.7.16";
+  version = "0.7.17";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -57,10 +59,10 @@ rustPlatform.buildRustPackage (finalAttrs: {
     owner = "ilyamiro";
     repo = "Ski";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-gBSSs2W/Hfo6XsuJvbmrDS1G/w8yxOm4RxFeAd+BDuQ=";
+    hash = "sha256-aCNHrTJyUjAkNsHZYBeap4puwd69cPVehtRFapK47cs=";
   };
 
-  cargoHash = "sha256-oeXzYKjAYOERLbl38YpIx3cZZkSsdUPrH6l5my9m7Mk=";
+  cargoHash = "sha256-ceLn3Rx1kOokbNLYqvQaDLsoiZ5LjYzmzBWmauAVpEU=";
 
   nativeBuildInputs = [
     pkg-config
