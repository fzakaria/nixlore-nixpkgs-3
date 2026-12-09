From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 7/7] python3Packages.plotpy: 2.12.1 -> 2.13.0
Date: Wed, 09 Dec 2026 05:18:33 +0000
Message-ID: <599695.patch.5b5e1d82db1a@nixpkgs.nixlore.dev>
In-Reply-To: <599695@nixpkgs.nixlore.dev>
References: <599695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599695/commits/5b5e1d82db1a574570308df38146e10af2a55968
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
---
 pkgs/development/python-modules/plotpy/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/plotpy/default.nix b/pkgs/development/python-modules/plotpy/default.nix
index 6990e2aa1013..b6cd47a257b7 100644
--- a/pkgs/development/python-modules/plotpy/default.nix
+++ b/pkgs/development/python-modules/plotpy/default.nix
@@ -32,14 +32,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "plotpy";
-  version = "2.12.1";
+  version = "2.13.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "PlotPyStack";
     repo = "PlotPy";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-jpf+sMk8Pd4HkXiWgNnk2DK5CDHQHOwhbJFjOOlQ9/g=";
+    hash = "sha256-0+3JCJMKFeeVJhErCjli4ks3vrV7l4u69an2ByZF310=";
   };
 
   build-system = [
