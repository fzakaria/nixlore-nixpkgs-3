From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/59] python3Packages.total-connect-client: 2026.9 -> 2026.12
Date: Mon, 28 Dec 2026 20:14:46 +0000
Message-ID: <608646.patch.d4c147ba7110@nixpkgs.nixlore.dev>
In-Reply-To: <608646@nixpkgs.nixlore.dev>
References: <608646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608646/commits/d4c147ba711027daa94a6fd94323133d530731c5
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261228201446.fvB07EFbGFnzkmkFiLji7Jz6mWMDmRF5769RUygVnfo@z>

Diff: https://github.com/craigjmidwinter/total-connect-client/compare/2026.9...2026.12

Changelog: https://github.com/craigjmidwinter/total-connect-client/releases/tag/2026.12
---
 .../python-modules/total-connect-client/default.nix           | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/total-connect-client/default.nix b/pkgs/development/python-modules/total-connect-client/default.nix
index a5157f478ac5..43517c84f28a 100644
--- a/pkgs/development/python-modules/total-connect-client/default.nix
+++ b/pkgs/development/python-modules/total-connect-client/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "total-connect-client";
-  version = "2026.9";
+  version = "2026.12";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "craigjmidwinter";
     repo = "total-connect-client";
     tag = version;
-    hash = "sha256-MUJEpkbgsAVND13wL0/kOGZ+HfsWby4qSRNIIDCCFN8=";
+    hash = "sha256-bRkObdGEGp9RAAaxSiblmqdA/nwknEO0+dHdcqdNEeI=";
   };
 
   build-system = [ setuptools ];
