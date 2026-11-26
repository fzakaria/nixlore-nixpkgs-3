From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 094/100] python3Packages.tencentcloud-sdk-python: 3.1.216 -> 3.1.217
Date: Thu, 26 Nov 2026 14:42:02 +0000
Message-ID: <593662.patch.a5f036080195@nixpkgs.nixlore.dev>
In-Reply-To: <593662@nixpkgs.nixlore.dev>
References: <593662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/593662/commits/a5f0360801957ded2899f6c45f8946fcd0152ef4
X-GitHub-Login: Merded
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261126144202.my4uKiY300RpS2ZiOipnesEGFekYFAZqDXmuU2hNQS0@z>

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.216...3.1.217

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.217/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index d29bcb3d5d94..89faa8e57428 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -9,14 +9,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.216";
+  version = "3.1.217";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-hJQEIL+K0shrCkbCL9EngIQVPRseE7nV9YfzhNLaggs=";
+    hash = "sha256-M9lOCIP4gQL0DWeyTr4JW26y3dNTcMn0BOMZsEVAtgU=";
   };
 
   build-system = [ setuptools ];
