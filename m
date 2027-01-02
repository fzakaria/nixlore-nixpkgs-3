From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] innoextract: 1.14.0 -> 1.15.0
Date: Sat, 02 Jan 2027 14:11:12 +0000
Message-ID: <610635.patch.778a17f248e7@nixpkgs.nixlore.dev>
In-Reply-To: <610635@nixpkgs.nixlore.dev>
References: <610635@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610635/commits/778a17f248e709ae692fdca4384d9eff101d56a1
X-GitHub-Login: imcvampire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/crazy-max/innoextract/releases/tag/v1.15.0
Diff: https://github.com/crazy-max/innoextract/compare/v1.14.0...v1.15.0
---
 pkgs/by-name/in/innoextract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index 9300ccba0685..cfb79e365abb 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "innoextract";
-  version = "1.14.0";
+  version = "1.15.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "crazy-max";
     repo = "innoextract";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-4HJHZ+EkYx9qOH3RsLwv91zw+S2nJZRmqaVTTU3dCHQ=";
+    hash = "sha256-R1U7FRZHe5YfDjKy6oHFFsmHdkKToaAIeKP9ElNNaE4=";
   };
 
   postPatch = ''
