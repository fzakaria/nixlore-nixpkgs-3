From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.226 -> 3.1.228
Date: Thu, 17 Dec 2026 07:31:33 +0000
Message-ID: <603547.patch.072969390649@nixpkgs.nixlore.dev>
In-Reply-To: <603547@nixpkgs.nixlore.dev>
References: <603547@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/603547/commits/0729693906495a5160c64e89c1d9da3f0e1d7f66
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.226...3.1.228

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.228/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 299b54e2c945..96f5a216f572 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.226";
+  version = "3.1.228";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-C2wOFev1lTAX1z17jSK5KDMuGKUi078VVed8T3hsUcs=";
+    hash = "sha256-GpvLRlWaKpSuRXy13wTxyGx0kjJvTOu9Vf9IU3jnM0Q=";
   };
 
   build-system = [ setuptools ];
