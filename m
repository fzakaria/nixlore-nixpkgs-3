From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.pysigma-pipeline-windows: 3.0.0 -> 3.1.0
Date: Mon, 28 Dec 2026 00:56:09 +0000
Message-ID: <608285.patch.8482f212beee@nixpkgs.nixlore.dev>
In-Reply-To: <608285@nixpkgs.nixlore.dev>
References: <608285@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608285/commits/8482f212beeecfd454543d3e5a631d73bccd7e2d
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/pysigma-pipeline-windows/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pysigma-pipeline-windows/default.nix b/pkgs/development/python-modules/pysigma-pipeline-windows/default.nix
index 91a25fbfdcd7..a9680dd76dcd 100644
--- a/pkgs/development/python-modules/pysigma-pipeline-windows/default.nix
+++ b/pkgs/development/python-modules/pysigma-pipeline-windows/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pysigma-pipeline-windows";
-  version = "3.0.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "SigmaHQ";
     repo = "pySigma-pipeline-windows";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-9NM4wgTm4jGXCmHZk9yUzg+OXJyHU4etzz0oiAjvYeQ=";
+    hash = "sha256-3XLWGRWcwLyhWuhJ5B8xS/hYkXQhh00BQy20nVtMwK0=";
   };
 
   build-system = [ poetry-core ];
