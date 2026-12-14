From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/5] python3Packages.sigima: 1.4.1 -> 1.4.2
Date: Mon, 14 Dec 2026 17:27:45 +0000
Message-ID: <602403.patch.91cef3b1d016@nixpkgs.nixlore.dev>
In-Reply-To: <602403@nixpkgs.nixlore.dev>
References: <602403@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602403/commits/91cef3b1d0163c433a82df31ef15e2e2f408963f
X-GitHub-Login: nixpkgs-ci
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
(cherry picked from commit c4b8edd78ffa1677ae9066204c8dcd30cfe83f49)
---
 pkgs/development/python-modules/sigima/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/sigima/default.nix b/pkgs/development/python-modules/sigima/default.nix
index 5d83c504c2c2..b376c70c9370 100644
--- a/pkgs/development/python-modules/sigima/default.nix
+++ b/pkgs/development/python-modules/sigima/default.nix
@@ -46,7 +46,7 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "sigima";
-  version = "1.4.1";
+  version = "1.4.2";
   pyproject = true;
   __darwinAllowLocalNetworking = true;
 
@@ -54,7 +54,7 @@ buildPythonPackage (finalAttrs: {
     owner = "DataLab-Platform";
     repo = "Sigima";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-hrkGBSWtKuLXVHi0RXyUWf66XkhLPgdOHaUTrNtBrVU=";
+    hash = "sha256-NuU704oGCZY8smXA2mzlsFg1VaWdyZrGaxGnFy1t1SM=";
   };
 
   build-system = [
