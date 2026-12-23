From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] soloist: 2.0.0 -> 2.1.1
Date: Wed, 23 Dec 2026 09:03:23 +0000
Message-ID: <606324.patch.32f73195fa58@nixpkgs.nixlore.dev>
In-Reply-To: <606324@nixpkgs.nixlore.dev>
References: <606324@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606324/commits/32f73195fa58d8aa0d309328da42495cd70231d4
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/so/soloist/package.nix | 10 +++++-----
 1 file changed, 5 insertions(+), 5 deletions(-)

diff --git a/pkgs/by-name/so/soloist/package.nix b/pkgs/by-name/so/soloist/package.nix
index a73d9e03e0db..d6ec27598507 100644
--- a/pkgs/by-name/so/soloist/package.nix
+++ b/pkgs/by-name/so/soloist/package.nix
@@ -15,18 +15,18 @@ let
   # Machine snapshots; update.sh mints fresh ones on update.
   sources = {
     x86_64-linux = fetchurl {
-      url = "https://web.archive.org/web/20261212130017id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
-      hash = "sha256-2O803upjlRRm9pVSHU8JAwKzTur2rcM50kIAU9vmAH8=";
+      url = "https://web.archive.org/web/20261223084946id_/https://soloist-builds.spotifycdn.com/soloist_release_x86_64.tar.gz";
+      hash = "sha256-f/leuzZQGHoHdBBvbENyT+oXQSYHa37olYZZrXZ18YY=";
     };
     aarch64-linux = fetchurl {
-      url = "https://web.archive.org/web/20261212130044id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
-      hash = "sha256-eKUM+1u02+PMBT+rvQzvTb3McUbcPrnNoE36Hep6GSE=";
+      url = "https://web.archive.org/web/20261223085001id_/https://soloist-builds.spotifycdn.com/soloist_release_arm64.tar.gz";
+      hash = "sha256-jQQt/TnHOv6IZvM0m2bOFe9ok++j9JzT/lLAlkvPFKM=";
     };
   };
 in
 stdenv.mkDerivation (finalAttrs: {
   pname = "soloist";
-  version = "2.0.0";
+  version = "2.1.1";
 
   strictDeps = true;
   __structuredAttrs = true;
