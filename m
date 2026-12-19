From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.mypy-boto3-iam: 1.45.0 -> 1.45.3
Date: Sat, 19 Dec 2026 09:39:29 +0000
Message-ID: <604580.patch.d8be5319d5eb@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/d8be5319d5eb416e80b5d1b799e4df373adc2100
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e506ab02532f..8c06bbda61db 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -602,8 +602,8 @@ in
       "sha256-OojnrgSbZXz7xl6/IXRgSwrWUHVGQe0y7pUV0IiZnfU=";
 
   mypy-boto3-iam =
-    buildMypyBoto3Package "iam" "1.45.0"
-      "sha256-KZmN35HqpSCG2mFGaLTfkXS6uUuw0op4SDV7drOLQxA=";
+    buildMypyBoto3Package "iam" "1.45.3"
+      "sha256-AG6V7suxV1FCMnMRU8A4rMKBteZSbbZ4NyiMIN41clw=";
 
   mypy-boto3-identitystore =
     buildMypyBoto3Package "identitystore" "1.45.0"
