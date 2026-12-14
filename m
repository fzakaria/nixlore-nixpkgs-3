From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.plotpy: 2.12.1 -> 2.13.0
Date: Mon, 14 Dec 2026 17:27:47 +0000
Message-ID: <602403.patch.2302317d3fa6@nixpkgs.nixlore.dev>
In-Reply-To: <602403@nixpkgs.nixlore.dev>
References: <602403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602403/commits/2302317d3fa6a682636b7faf2a45d540f691d35b
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit 0d1c57d31f710a0cfd882985410bb08a43c7d98f)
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
