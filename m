From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/2] python3Packages.alibabacloud-tea-openapi: 0.4.9 -> 0.4.10
Date: Tue, 29 Dec 2026 22:06:54 +0000
Message-ID: <609157.patch.68f168791aab@nixpkgs.nixlore.dev>
In-Reply-To: <609157@nixpkgs.nixlore.dev>
References: <609157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609157/commits/68f168791aab8c6233c02aad190a179dee3e24a2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-tea-openapi/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
index 9a4766be1fac..879eac3fb4b7 100644
--- a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-tea-openapi";
-  version = "0.4.9";
+  version = "0.4.10";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_tea_openapi";
     inherit (finalAttrs) version;
-    hash = "sha256-sf9ZwH5lGH1cvjYQ7jT6T5yaElZGSv0r8f7y0WcBpYs=";
+    hash = "sha256-BPEXU6K12b3YkYTNV0c5ewAE+ewInjy/+ALNAwvhADY=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
