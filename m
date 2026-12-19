From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.tencentcloud-sdk-python: 3.1.228 -> 3.1.229
Date: Sat, 19 Dec 2026 09:40:03 +0000
Message-ID: <604580.patch.f77bf9afdc06@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/f77bf9afdc06a8f110019eb9e7a374b1ff4ac6ba
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.228...3.1.229

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.229/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 96f5a216f572..2fea6426546f 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.228";
+  version = "3.1.229";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-GpvLRlWaKpSuRXy13wTxyGx0kjJvTOu9Vf9IU3jnM0Q=";
+    hash = "sha256-ibb8Nm96n136sJzFBgYsvi7RZm4fbr0RLLgnuzKYRdE=";
   };
 
   build-system = [ setuptools ];
