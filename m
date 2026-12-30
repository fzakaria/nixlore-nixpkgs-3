From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] innoextract: 1.13.0 -> 1.14.0
Date: Wed, 30 Dec 2026 19:48:31 +0000
Message-ID: <609553.patch.83b4168fe612@nixpkgs.nixlore.dev>
In-Reply-To: <609553@nixpkgs.nixlore.dev>
References: <609553@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609553/commits/83b4168fe6125ff68913b6db703b9e557e81f266
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/crazy-max/innoextract/compare/v1.13.0...v1.14.0
Changelog: https://github.com/crazy-max/innoextract/releases/tag/v1.14.0
---
 pkgs/by-name/in/innoextract/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/in/innoextract/package.nix b/pkgs/by-name/in/innoextract/package.nix
index bf879d2491ed..9300ccba0685 100644
--- a/pkgs/by-name/in/innoextract/package.nix
+++ b/pkgs/by-name/in/innoextract/package.nix
@@ -13,7 +13,7 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "innoextract";
-  version = "1.13.0";
+  version = "1.14.0";
 
   __structuredAttrs = true;
   strictDeps = true;
@@ -22,7 +22,7 @@ stdenv.mkDerivation (finalAttrs: {
     owner = "crazy-max";
     repo = "innoextract";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5o+91k4ltjN7aFhdn/JL/bwEg20PZZsgTJqqRK91oWE=";
+    hash = "sha256-4HJHZ+EkYx9qOH3RsLwv91zw+S2nJZRmqaVTTU3dCHQ=";
   };
 
   postPatch = ''
