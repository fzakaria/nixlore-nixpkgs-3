From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 15/49] python3Packages.tencentcloud-sdk-python: 3.1.229 -> 3.1.230
Date: Mon, 21 Dec 2026 09:32:20 +0000
Message-ID: <605404.patch.11677cbeafc4@nixpkgs.nixlore.dev>
In-Reply-To: <605404@nixpkgs.nixlore.dev>
References: <605404@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605404/commits/11677cbeafc47cc83f6fa5ea1a91b08c5cdec442
X-GitHub-Login: Uzlkav
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Diff: https://github.com/TencentCloud/tencentcloud-sdk-python/compare/3.1.229...3.1.230

Changelog: https://github.com/TencentCloud/tencentcloud-sdk-python/blob/3.1.230/CHANGELOG.md
---
 .../python-modules/tencentcloud-sdk-python/default.nix        | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
index 2fea6426546f..85fa5fa4792f 100644
--- a/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
+++ b/pkgs/development/python-modules/tencentcloud-sdk-python/default.nix
@@ -11,14 +11,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "tencentcloud-sdk-python";
-  version = "3.1.229";
+  version = "3.1.230";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "TencentCloud";
     repo = "tencentcloud-sdk-python";
     tag = finalAttrs.version;
-    hash = "sha256-ibb8Nm96n136sJzFBgYsvi7RZm4fbr0RLLgnuzKYRdE=";
+    hash = "sha256-Nf8Iaq9USVwJwkQR/k/ltfF1hU7jaYK9geuyVevyUsE=";
   };
 
   build-system = [ setuptools ];
