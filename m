From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.231 -> 3.1.232
Date: Wed, 23 Dec 2026 20:17:56 +0000
Message-ID: <606611.patch.4aff79148093@nixpkgs.nixlore.dev>
In-Reply-To: <606611@nixpkgs.nixlore.dev>
References: <606611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606611/commits/4aff79148093ddd7c585afc6883a66308957e436
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.231...3.1.232

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.232/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 46e44b1d4f2e..97bc6a765a19 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.231";
+  version = "3.1.232";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-V7Z6+JAzzg/0k64HRdxOknXn5yc1MZSq+sU8unWOKt4=";
+    hash = "sha256-CMnYp18bI153ouD15L7osp5iUCRdh1YjfWqRCRobHZE=";
   };
 
   build-system = [ setuptools ];
