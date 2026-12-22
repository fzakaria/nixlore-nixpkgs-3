From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.230 -> 3.1.231
Date: Tue, 22 Dec 2026 08:33:49 +0000
Message-ID: <605914.patch.150bcb9ef756@nixpkgs.nixlore.dev>
In-Reply-To: <605914@nixpkgs.nixlore.dev>
References: <605914@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605914/commits/150bcb9ef7569b652fa0674a65343dd54c5fe8ed
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261222083349.ayunR96VNDGQByppVN4oFB-VEBIGUjfvMFkVk1zmauY@z>

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.230...3.1.231

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.231/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 85fa5fa4792f..46e44b1d4f2e 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.230";
+  version = "3.1.231";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-Nf8Iaq9USVwJwkQR/k/ltfF1hU7jaYK9geuyVevyUsE=";
+    hash = "sha256-V7Z6+JAzzg/0k64HRdxOknXn5yc1MZSq+sU8unWOKt4=";
   };
 
   build-system = [ setuptools ];
