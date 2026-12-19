From: "Niklas Korz" <niklas@niklaskorz.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] fider: 0.27.0 -> 0.42.0
Date: Sat, 19 Dec 2026 14:17:00 +0000
Message-ID: <604677.patch.89a7d4f5799e@nixpkgs.nixlore.dev>
In-Reply-To: <604677@nixpkgs.nixlore.dev>
References: <604677@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604677/commits/89a7d4f5799eb1fc713e65ca2ed0b50e5b02f4a2
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/getfider/fider/compare/v0.27.0...v0.42.0
---
 pkgs/by-name/fi/fider/package.nix | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/pkgs/by-name/fi/fider/package.nix b/pkgs/by-name/fi/fider/package.nix
index fb0b1fd9ede2..221125d25760 100644
--- a/pkgs/by-name/fi/fider/package.nix
+++ b/pkgs/by-name/fi/fider/package.nix
@@ -9,13 +9,13 @@
 
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "fider";
-  version = "0.27.0";
+  version = "0.42.0";
 
   src = fetchFromGitHub {
     owner = "getfider";
     repo = "fider";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-2aV6f4cgO89hIqksT/kutR+ZRTGncuS04kJ5xZZC5Ds=";
+    hash = "sha256-f/gBHM8E7DAn8mFEt9NTiJ8FJE1L9cTKqnFY1A1i5oI=";
   };
 
   dontConfigure = true;
@@ -30,8 +30,8 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   #   vendorHash = "...";
   #   npmDepsHash = "...";
   # })
-  vendorHash = "sha256-4ilOdUblpwteY0ZInitSuzuB8mU1ltYgRJjla6LiziU=";
-  npmDepsHash = "sha256-c8CFMMmFcLZkJL50bfLlk2HP9B/rexNZ2WWJkV0x4Rk=";
+  vendorHash = "sha256-D+PIqKGmBEGRGbpen4BeJJX9URc1b+OqLs/Q7av/KOA=";
+  npmDepsHash = "sha256-lgwZezG2h+ScO8Ehip01S+lVJtpVKuq67dswrZcW1rI=";
 
   server = callPackage ./server.nix {
     inherit (finalAttrs)
