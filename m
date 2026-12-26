From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.vsure: 2.10.2 -> 2.10.3
Date: Sat, 26 Dec 2026 10:39:37 +0000
Message-ID: <607592.patch.ee8311f1e935@nixpkgs.nixlore.dev>
In-Reply-To: <607592@nixpkgs.nixlore.dev>
References: <607592@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607592/commits/ee8311f1e9352535d80a31dea9d3f0ffaec2d51d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changelog: https://github.com/persandstrom/python-verisure#version-history
---
 pkgs/development/python-modules/vsure/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/vsure/default.nix b/pkgs/development/python-modules/vsure/default.nix
index 0c03057cb903..22b6f9993022 100644
--- a/pkgs/development/python-modules/vsure/default.nix
+++ b/pkgs/development/python-modules/vsure/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "vsure";
-  version = "2.10.2";
+  version = "2.10.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-jBHuMA8rfV7sspHnUpWZzjIIOV5IDEG3/Wij639J9vs=";
+    hash = "sha256-syxU4aAcwpmyP5yjw4OSoBY7S8nyB64ehlMv3Lzh8Rk=";
   };
 
   build-system = [ setuptools ];
