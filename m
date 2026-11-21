From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] teams-for-linux: 2.34.0 -> 2.35.1
Date: Sat, 21 Nov 2026 12:31:46 +0000
Message-ID: <591265.patch.3c23032fcb24@nixpkgs.nixlore.dev>
In-Reply-To: <591265@nixpkgs.nixlore.dev>
References: <591265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/591265/commits/3c23032fcb24a4bbf8aab5c01b1c341ef79f6e39
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/te/teams-for-linux/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/te/teams-for-linux/package.nix b/pkgs/by-name/te/teams-for-linux/package.nix
index 655b4c849815..08483f8b458d 100644
--- a/pkgs/by-name/te/teams-for-linux/package.nix
+++ b/pkgs/by-name/te/teams-for-linux/package.nix
@@ -19,16 +19,16 @@ let
 in
 buildNpmPackage rec {
   pname = "teams-for-linux";
-  version = "2.34.0";
+  version = "2.35.1";
 
   src = fetchFromGitHub {
     owner = "IsmaelMartinez";
     repo = "teams-for-linux";
     tag = "v${version}";
-    hash = "sha256-TMFF2KjgLEA1BL8u2xfZiZZa/RwRZCoueDmK73wx1co=";
+    hash = "sha256-7kF6Xpk8/W3HOPBvqozyNca10vmJzC5cc/N027kJU6U=";
   };
 
-  npmDepsHash = "sha256-53EDFNBzQwrxHzLzRgxeTpGMDIci7l3nWh8snB7ESLI=";
+  npmDepsHash = "sha256-eYQ24IBBrPQcKx7TAp7BnH7msBq15Mlk6UGhS6nagyw=";
 
   nativeBuildInputs = [
     makeWrapper
