From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/45] python3Packages.tencentcloud-sdk-python: 3.1.235 -> 3.1.237
Date: Sat, 08 Aug 2026 19:58:44 +0000
Message-ID: <550583.patch.c8403b7ec0de@nixpkgs.nixlore.dev>
In-Reply-To: <550583@nixpkgs.nixlore.dev>
References: <550583@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/550583/commits/c8403b7ec0de097e6e4669569f715fa0ad9ea815
X-GitHub-Login: ninelore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.235...3.1.237

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.237/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index fc245449fbe5..c8cbfa8094e3 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.235";
+  version = "3.1.237";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-gR7+6XjZfJhoEOcNaGNNqqyoZn2Vu5sg4Wd05p8MEY4=";
+    hash = "sha256-gxofpp3+tdXfEPX52XBv3/HTAlBoVVYoEoNvsabn8kQ=";
   };
 
   build-system = [ setuptools ];
