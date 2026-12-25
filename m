From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] niks3: 1.19.0 -> 1.20.0
Date: Fri, 25 Dec 2026 20:41:39 +0000
Message-ID: <607373.patch.e60b74bd57a1@nixpkgs.nixlore.dev>
In-Reply-To: <607373@nixpkgs.nixlore.dev>
References: <607373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607373/commits/e60b74bd57a186dfdfb143a9aee1d221431bfef5
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Mic92/niks3/compare/v1.19.0...v1.20.0

Changelog: https://github.com/Mic92/niks3/releases/tag/v1.20.0
---
 pkgs/by-name/ni/niks3/package.nix | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/pkgs/by-name/ni/niks3/package.nix b/pkgs/by-name/ni/niks3/package.nix
index 937196a1ca7e..c43f787eda9f 100644
--- a/pkgs/by-name/ni/niks3/package.nix
+++ b/pkgs/by-name/ni/niks3/package.nix
@@ -9,17 +9,17 @@
 
 buildGoModule (finalAttrs: {
   pname = "niks3";
-  version = "1.19.0";
+  version = "1.20.0";
   __structuredAttrs = true;
 
   src = fetchFromGitHub {
     owner = "Mic92";
     repo = "niks3";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-shQ1apGK+oPUvQhTaMXkTlSKyFWSy34iyisqTqQPvaQ=";
+    hash = "sha256-q7DzX4DZJ1eLeQtbwEEmY1Uj4vzB3DxHcdF08jG8GjY=";
   };
 
-  vendorHash = "sha256-9o8GjSe18J5kMXMin4Nb5TfdGlzVptp0PNoWbMdVowg=";
+  vendorHash = "sha256-OEn20MmKWqI/+RN4V37Dh3ksK1P+MTNMOJFay91Wwa0=";
 
   subPackages = [
     "cmd/niks3"
