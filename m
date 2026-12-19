From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] tutanota-desktop: 375.261202.1 -> 377.261215.0
Date: Sat, 19 Dec 2026 23:20:11 +0000
Message-ID: <604848.patch.2a6558d171ae@nixpkgs.nixlore.dev>
In-Reply-To: <604848@nixpkgs.nixlore.dev>
References: <604848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604848/commits/2a6558d171ae5153bd6ae95e544fedb57561f7d8
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(cherry picked from commit 30fe37ffb3bc976c7f6ec0ee44beca0187b441f6)
---
 pkgs/by-name/tu/tutanota-desktop/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/tu/tutanota-desktop/package.nix b/pkgs/by-name/tu/tutanota-desktop/package.nix
index a1eef5f13641..9a3007490682 100644
--- a/pkgs/by-name/tu/tutanota-desktop/package.nix
+++ b/pkgs/by-name/tu/tutanota-desktop/package.nix
@@ -9,16 +9,16 @@
 
 let
   pname = "tutanota-desktop";
-  version = "375.261202.1";
+  version = "377.261215.0";
 
   linuxSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-linux.AppImage";
-    hash = "sha256-Wg9waDVYL/Qia4Ijea/RUVU8mGs6jK+LHBKnJbM/wao=";
+    hash = "sha256-C3PeDZtRfXy0MSKSdLSy15ZiFGOUg+xt4DkddplwKHU=";
   };
 
   darwinSrc = fetchurl {
     url = "https://github.com/tutao/tutanota/releases/download/tutanota-desktop-release-${version}/tutanota-desktop-mac.dmg";
-    hash = "sha256-r1CzoFftdURok9WmmOV9nequh3kILhMJqcicPmVFYy0=";
+    hash = "sha256-szE89Pbndaqkl0zoFY+xqqYAYhbKij20N2p8L9Z/JDM=";
   };
 
   passthru.updateScript = ./update.sh;
