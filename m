From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.skl2onnx: 1.20.0 -> 1.21.0
Date: Sun, 20 Dec 2026 03:59:19 +0000
Message-ID: <604928.patch.f11fdf9ec174@nixpkgs.nixlore.dev>
In-Reply-To: <604928@nixpkgs.nixlore.dev>
References: <604928@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604928/commits/f11fdf9ec174ee3c0b341c212d73b2e5a3f191fe
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/skl2onnx/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/skl2onnx/default.nix b/pkgs/development/python-modules/skl2onnx/default.nix
index 6bf63d4c5e86..2bcd5dfd7d3b 100644
--- a/pkgs/development/python-modules/skl2onnx/default.nix
+++ b/pkgs/development/python-modules/skl2onnx/default.nix
@@ -16,12 +16,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "skl2onnx";
-  version = "1.20.0";
+  version = "1.21.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-x06oJ9kroYb+ZZaV6PyYnNl7/DIO3OPTK5k2pYeNoQo=";
+    hash = "sha256-0YTroLtXOsX1lRCxB7BmcuxcRJ87Hm8akd9H17xVD8A=";
   };
 
   build-system = [ setuptools ];
