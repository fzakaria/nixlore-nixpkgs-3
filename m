From: "phanirithvij" <phanirithvij2000@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.sigima: 1.4.1 -> 1.4.2
Date: Wed, 09 Dec 2026 05:18:29 +0000
Message-ID: <599695.patch.a5cbdf0edc52@nixpkgs.nixlore.dev>
In-Reply-To: <599695@nixpkgs.nixlore.dev>
References: <599695@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/599695/commits/a5cbdf0edc52da5b9ca764d8b2bce7a55e25459f
X-GitHub-Login: phanirithvij
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261209051829.1HzIeAr64dL0Eh4t5PmjU0wA3VIAvAIOwOTqCF3PBW8@z>

Signed-off-by: phanirithvij <phanirithvij2000@gmail.com>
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
