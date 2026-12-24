From: "Keenan Weaver" <keenanweaver@protonmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] faugus-launcher: 2.7.0 -> 2.7.2
Date: Thu, 24 Dec 2026 22:49:48 +0000
Message-ID: <607074.patch.e9c00fe4911e@nixpkgs.nixlore.dev>
In-Reply-To: <607074@nixpkgs.nixlore.dev>
References: <607074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607074/commits/e9c00fe4911e47da5826761e3691132e08e47c2d
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/Faugus/faugus-launcher/compare/2.7.0...2.7.2

Changelog: https://github.com/Faugus/faugus-launcher/releases/tag/2.7.2
---
 pkgs/by-name/fa/faugus-launcher/package.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/by-name/fa/faugus-launcher/package.nix b/pkgs/by-name/fa/faugus-launcher/package.nix
index e5c27aed8801..64d7ed1e9c79 100644
--- a/pkgs/by-name/fa/faugus-launcher/package.nix
+++ b/pkgs/by-name/fa/faugus-launcher/package.nix
@@ -32,13 +32,13 @@
 
 python3Packages.buildPythonApplication (finalAttrs: {
   pname = "faugus-launcher";
-  version = "2.7.0";
+  version = "2.7.2";
 
   src = fetchFromGitHub {
     owner = "Faugus";
     repo = "faugus-launcher";
     tag = finalAttrs.version;
-    hash = "sha256-M0fmHeVCeQsIHjaaeH2PXPV7r2PR0cSljUxrxoH2/CQ=";
+    hash = "sha256-MbSrbjEH0dmp+b2Vp8LVmhijuvkcCTXcakp7I0izj14=";
   };
 
   postPatch = ''
