From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.tencentcloud-sdk-python: 3.1.225 -> 3.1.226
Date: Mon, 14 Dec 2026 09:17:32 +0000
Message-ID: <602246.patch.e331cb5313c6@nixpkgs.nixlore.dev>
In-Reply-To: <602246@nixpkgs.nixlore.dev>
References: <602246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602246/commits/e331cb5313c61e9291aca5882dc287f346c515ae
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.225...3.1.226

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.226/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index d202434522b7..299b54e2c945 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.225";
+  version = "3.1.226";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-iZDi+OzHV9DguOL3so2SNLtfoIJdUCsJFY410CYK/Zs=";
+    hash = "sha256-C2wOFev1lTAX1z17jSK5KDMuGKUi078VVed8T3hsUcs=";
   };
 
   build-system = [ setuptools ];
