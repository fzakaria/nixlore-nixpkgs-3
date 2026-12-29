From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.234 -> 3.1.235
Date: Tue, 29 Dec 2026 09:40:57 +0000
Message-ID: <608859.patch.d7f7097e9b8d@nixpkgs.nixlore.dev>
In-Reply-To: <608859@nixpkgs.nixlore.dev>
References: <608859@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608859/commits/d7f7097e9b8d4a7539fe1231114bb05ca6a65ea6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.234...3.1.235

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.235/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index fdc9e6352eba..fc245449fbe5 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.234";
+  version = "3.1.235";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-KbYGRwYnHyZYkcevgHdGCtQLbz2KT+8ycZ2sOUPT92Q=";
+    hash = "sha256-gR7+6XjZfJhoEOcNaGNNqqyoZn2Vu5sg4Wd05p8MEY4=";
   };
 
   build-system = [ setuptools ];
