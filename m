From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvicare: 2.67.0 -> 2.69.0
Date: Thu, 17 Dec 2026 07:36:42 +0000
Message-ID: <603551.patch.8575987722c7@nixpkgs.nixlore.dev>
In-Reply-To: <603551@nixpkgs.nixlore.dev>
References: <603551@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603551/commits/8575987722c7d3610f322a4d732c8a87774fba11
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/openviess/PyViCare/compare/2.67.0...2.69.0

Changelog: https://github.com/openviess/PyViCare/releases/tag/2.69.0
---
 pkgs/development/python-modules/pyvicare/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvicare/default.nix b/pkgs/development/python-modules/pyvicare/default.nix
index c30e9bbca4a5..13d1c3138bb7 100644
--- a/pkgs/development/python-modules/pyvicare/default.nix
+++ b/pkgs/development/python-modules/pyvicare/default.nix
@@ -13,14 +13,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyvicare";
-  version = "2.67.0";
+  version = "2.69.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "openviess";
     repo = "PyViCare";
     tag = finalAttrs.version;
-    hash = "sha256-8rzjrr7fWwyD22HRtBM6Esaun4Cu74XEmXaYwY066gk=";
+    hash = "sha256-S2d7SaFSWyqTpSGwSYHO2S9CU3TzTR5wp9Yso1M6otU=";
   };
 
   build-system = [ hatchling ];
