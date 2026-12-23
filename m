From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] v2ray-rules-dat: 202612112204 -> 202612222203
Date: Wed, 23 Dec 2026 00:01:18 +0000
Message-ID: <606213.patch.74e02010de8e@nixpkgs.nixlore.dev>
In-Reply-To: <606213@nixpkgs.nixlore.dev>
References: <606213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606213/commits/74e02010de8e35c2d0a8337681f4e7e79eba1f11
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/by-name/v2/v2ray-rules-dat/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/v2/v2ray-rules-dat/package.nix b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
index 67d4c104739f..a38367173222 100644
--- a/pkgs/by-name/v2/v2ray-rules-dat/package.nix
+++ b/pkgs/by-name/v2/v2ray-rules-dat/package.nix
@@ -5,7 +5,7 @@
 }:
 stdenvNoCC.mkDerivation (finalAttrs: {
   pname = "v2ray-rules-dat";
-  version = "202612112204";
+  version = "202612222203";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -26,11 +26,11 @@ stdenvNoCC.mkDerivation (finalAttrs: {
   passthru = {
     geoipDat = fetchurl {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geoip.dat";
-      hash = "sha256-UfLWXcZCczQjWwnhR3ljwIckHSXwwWu/nadE0fS1EBM=";
+      hash = "sha256-zP+vedPXbgR0699cmrwzzWkS9ooiiYq93zLIwGPw7u8=";
     };
     geositeDat = fetchurl {
       url = "https://github.com/Loyalsoldier/v2ray-rules-dat/releases/download/${finalAttrs.version}/geosite.dat";
-      hash = "sha256-WTyLe8N5yo7r8Gj7Wyq+vhil5eUoOrEY4aB3530F9rA=";
+      hash = "sha256-beLiCBmdk+zsPdbSioGueL5GScOzFgWucOQO09a0cYQ=";
     };
     updateScript = ./update.sh;
   };
