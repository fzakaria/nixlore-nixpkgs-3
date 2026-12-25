From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.232 -> 3.1.234
Date: Fri, 25 Dec 2026 09:00:21 +0000
Message-ID: <607153.patch.ce3aafcc9a43@nixpkgs.nixlore.dev>
In-Reply-To: <607153@nixpkgs.nixlore.dev>
References: <607153@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607153/commits/ce3aafcc9a43ac5826001f5877053880560a3971
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.232...3.1.234

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.234/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 97bc6a765a19..fdc9e6352eba 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.232";
+  version = "3.1.234";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-CMnYp18bI153ouD15L7osp5iUCRdh1YjfWqRCRobHZE=";
+    hash = "sha256-KbYGRwYnHyZYkcevgHdGCtQLbz2KT+8ycZ2sOUPT92Q=";
   };
 
   build-system = [ setuptools ];
