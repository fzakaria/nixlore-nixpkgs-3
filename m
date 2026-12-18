From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/3] python3Packages.pylibacl: 0.7.3 -> 0.8.0
Date: Fri, 18 Dec 2026 08:54:53 +0000
Message-ID: <604107.patch.678dede13e0d@nixpkgs.nixlore.dev>
In-Reply-To: <604107@nixpkgs.nixlore.dev>
References: <604107@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604107/commits/678dede13e0d186b248cb32a1c8c35609af8d6e5
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog:
https://github.com/iustin/pylibacl/blob/refs/tags/v0.8.0/NEWS.md
Diff: https://github.com/iustin/pylibacl/compare/v0.7.3...v0.8.0

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/pylibacl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pylibacl/default.nix b/pkgs/development/python-modules/pylibacl/default.nix
index 856c79bf2438..3ae0e7ef37c6 100644
--- a/pkgs/development/python-modules/pylibacl/default.nix
+++ b/pkgs/development/python-modules/pylibacl/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pylibacl";
-  version = "0.7.3";
+  version = "0.8.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "iustin";
     repo = "pylibacl";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-5R8/U9RNRO+z/SVoiT4pWKV13SP85IFI47w9oCL8Mrw=";
+    hash = "sha256-NJThqEcc6hD/Mt6wxexgoXnGXoneJgnL2jto45BAkdQ=";
   };
 
   build-system = [ setuptools ];
