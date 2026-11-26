From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 011/100] python3Packages.py-synologydsm-api: 2.12.0 -> 2.12.2
Date: Thu, 26 Nov 2026 14:40:39 +0000
Message-ID: <593662.patch.f6bec380ac91@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/f6bec380ac91b213b71c253b4f87df2c99af5e2f
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144039.lz8VgfYi_LTsIFwAvwJHxQmbaVRexVL_7txFqUp5E2U@z>

---
 .../development/python-modules/py-synologydsm-api/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/py-synologydsm-api/default.nix b/pkgs/development/python-modules/py-synologydsm-api/default.nix
index 535fa8805004..ae1e4ef28e52 100644
--- a/pkgs/development/python-modules/py-synologydsm-api/default.nix
+++ b/pkgs/development/python-modules/py-synologydsm-api/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage rec {
   pname = "py-synologydsm-api";
-  version = "2.12.0";
+  version = "2.12.2";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "mib1185";
     repo = "py-synologydsm-api";
     tag = "v${version}";
-    hash = "sha256-YLR3q5pJKrrYlLBCHLcd21Y3xh8eHoFe0+pCF3ABAaU=";
+    hash = "sha256-s9E+kLUmAqHg49/UwONBnHf/vOXPssGdjemAntM52+I=";
   };
 
   build-system = [ setuptools ];
