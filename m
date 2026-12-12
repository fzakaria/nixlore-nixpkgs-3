From: "K900" <me@0upti.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] freerdp: 3.34.0 -> 3.34.2
Date: Sat, 12 Dec 2026 15:19:41 +0000
Message-ID: <601400.patch.d61ddfd72b07@nixpkgs.nixlore.dev>
In-Reply-To: <601400@nixpkgs.nixlore.dev>
References: <601400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601400/commits/d61ddfd72b07485229bf0537013eb6d663dab03c
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261212151941.CRm_VnfvrWj-wLoITAY0fitM5F63N3j-h27kJHooWTg@z>

Diff: https://github.com/FreeRDP/FreeRDP/compare/3.34.0...3.34.2

Changelog: https://github.com/FreeRDP/FreeRDP/releases/tag/3.34.2
---
 pkgs/by-name/fr/freerdp/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fr/freerdp/package.nix b/pkgs/by-name/fr/freerdp/package.nix
index aecd3c844770..840ea1a3ae03 100644
--- a/pkgs/by-name/fr/freerdp/package.nix
+++ b/pkgs/by-name/fr/freerdp/package.nix
@@ -72,13 +72,13 @@
 
 stdenv.mkDerivation (finalAttrs: {
   pname = "freerdp";
-  version = "3.34.0";
+  version = "3.34.2";
 
   src = fetchFromGitHub {
     owner = "FreeRDP";
     repo = "FreeRDP";
     tag = finalAttrs.version;
-    hash = "sha256-uTni9ds9Uom0mA8/uyTHMOtjxTtc8AH24fxQPrKCj6Y=";
+    hash = "sha256-Jf3oKW0cfC4uV1PV/AYKan0kD3n1w55vqQvHE5gk9jE=";
   };
 
   postPatch = ''
