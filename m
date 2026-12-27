From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-openpyxl: 3.1.5.20261204 -> 3.1.5.20261227
Date: Sun, 27 Dec 2026 17:55:23 +0000
Message-ID: <608148.patch.f95c01223718@nixpkgs.nixlore.dev>
In-Reply-To: <608148@nixpkgs.nixlore.dev>
References: <608148@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608148/commits/f95c01223718bdddfb0a58fd2481de292959b2df
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-openpyxl/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-openpyxl/default.nix b/pkgs/development/python-modules/types-openpyxl/default.nix
index 32d649a1ec54..804a3e84fa41 100644
--- a/pkgs/development/python-modules/types-openpyxl/default.nix
+++ b/pkgs/development/python-modules/types-openpyxl/default.nix
@@ -6,14 +6,14 @@
 }:
 buildPythonPackage (finalAttrs: {
   pname = "types-openpyxl";
-  version = "3.1.5.20261204";
+  version = "3.1.5.20261227";
 
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_openpyxl";
     inherit (finalAttrs) version;
-    hash = "sha256-u/7ulaG/QbOmJk9qOtihdG9QlEUunPC+ftsSCpAtEE0=";
+    hash = "sha256-gZvcjqcR8efLHUq/T8JFEkz17+hu1CbfkPHh/ZeHS9A=";
   };
 
   build-system = [ setuptools ];
