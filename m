From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.alibabacloud-tea-openapi: 0.4.8 -> 0.4.9
Date: Thu, 17 Dec 2026 08:16:05 +0000
Message-ID: <603568.patch.dd02019b9782@nixpkgs.nixlore.dev>
In-Reply-To: <603568@nixpkgs.nixlore.dev>
References: <603568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603568/commits/dd02019b9782adadf2a81e2640d5837d7b6359ea
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../python-modules/alibabacloud-tea-openapi/default.nix       | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
index 609b5b3e62ec..9a4766be1fac 100644
--- a/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
+++ b/pkgs/development/python-modules/alibabacloud-tea-openapi/default.nix
@@ -12,13 +12,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "alibabacloud-tea-openapi";
-  version = "0.4.8";
+  version = "0.4.9";
   pyproject = true;
 
   src = fetchPypi {
     pname = "alibabacloud_tea_openapi";
     inherit (finalAttrs) version;
-    hash = "sha256-B6emOfoBG1sHcTmidEHmosLQ6Uw57MF0UJbmFA9urkg=";
+    hash = "sha256-sf9ZwH5lGH1cvjYQ7jT6T5yaElZGSv0r8f7y0WcBpYs=";
   };
 
   pythonRelaxDeps = [ "cryptography" ];
