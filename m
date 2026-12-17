From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyelectra: 2.1.0 -> 2.5.0
Date: Thu, 17 Dec 2026 22:40:47 +0000
Message-ID: <603981.patch.d640030f8c28@nixpkgs.nixlore.dev>
In-Reply-To: <603981@nixpkgs.nixlore.dev>
References: <603981@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603981/commits/d640030f8c283975a5e6b2de94bd00ec3b044f2c
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261217224047.MOXlwhDxpE47tFF142WBDvIzZE5g2lNWTgfW9fYQTHE@z>

---
 pkgs/development/python-modules/pyelectra/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyelectra/default.nix b/pkgs/development/python-modules/pyelectra/default.nix
index 01aecac85893..a959978fad78 100644
--- a/pkgs/development/python-modules/pyelectra/default.nix
+++ b/pkgs/development/python-modules/pyelectra/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyelectra";
-  version = "2.1.0";
+  version = "2.5.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "jafar-atili";
     repo = "pyelectra";
     tag = finalAttrs.version;
-    hash = "sha256-GLnRcastKEqx30GsGhveQ+QPJWqtgr4uQ0Z1fmJJ3xI=";
+    hash = "sha256-bRahQ7oMfXPlCM7KiVClooDkFO+Cj3eGvTMNl/FpYTo=";
   };
 
   build-system = [ setuptools ];
