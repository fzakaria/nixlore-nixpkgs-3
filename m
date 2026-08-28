From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.tencentcloud-sdk-python: 3.1.237 -> 3.1.238
Date: Fri, 28 Aug 2026 20:54:49 +0000
Message-ID: <557507.patch.1679f5182394@nixpkgs.nixlore.dev>
In-Reply-To: <557507@nixpkgs.nixlore.dev>
References: <557507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/557507/commits/1679f51823947676a8c4f13dfd6964c73efe0ebd
X-GitHub-Login: llakala
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20260828205449.Q4yUEL4oEINQrWsAwBhPBu0IrNRrjfvxhq82d4OTqZ8@z>

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.237...3.1.238

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.238/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index c8cbfa8094e3..2356117ad9fa 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.237";
+  version = "3.1.238";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-gxofpp3+tdXfEPX52XBv3/HTAlBoVVYoEoNvsabn8kQ=";
+    hash = "sha256-+Ojlac+5KtDv1e0lG9swOJXMkZP2YqI3GVktN0q7sm8=";
   };
 
   build-system = [ setuptools ];
