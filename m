From: "Gaetan Lepage" <gaetan@glepage.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.dask-histogram: 2026.2.0 -> 2026.12.0
Date: Tue, 29 Dec 2026 14:39:19 +0000
Message-ID: <608952.patch.dd546fd7ade8@nixpkgs.nixlore.dev>
In-Reply-To: <608952@nixpkgs.nixlore.dev>
References: <608952@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608952/commits/dd546fd7ade8b47e0a305f8c4261dee78853a38b
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261229143919.Y0O7UFmrQIJUx7sx50TwoN7EBsbbZhUvLDC75M5mRUY@z>

Diff: https://github.com/dask-contrib/dask-histogram/compare/2026.2.0...2026.12.0

Changelog: https://github.com/dask-contrib/dask-histogram/releases/tag/2026.12.0
---
 pkgs/development/python-modules/dask-histogram/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/dask-histogram/default.nix b/pkgs/development/python-modules/dask-histogram/default.nix
index c48cc6a79c9b..55f5fc0ff5ba 100644
--- a/pkgs/development/python-modules/dask-histogram/default.nix
+++ b/pkgs/development/python-modules/dask-histogram/default.nix
@@ -18,14 +18,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "dask-histogram";
-  version = "2026.2.0";
+  version = "2026.12.0";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "dask-contrib";
     repo = "dask-histogram";
     tag = finalAttrs.version;
-    hash = "sha256-F48mFKP3XLYOn4TuiU3HGHTd089kPk0dF2XnJot5s+I=";
+    hash = "sha256-fBIM4eSvbBN/oTaoLsxF3eV7gyJk6ZPxZfhRy/Iw6AI=";
   };
 
   build-system = [
