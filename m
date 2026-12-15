From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 079/100] python3Packages.mypy-boto3-iam: 1.44.20 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:18 +0000
Message-ID: <602713.patch.307a43a160f1@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/307a43a160f11aee26980e0a004fe09bf89b346c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f9204a512b0f..511848b0637a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -602,8 +602,8 @@ in
       "sha256-OojnrgSbZXz7xl6/IXRgSwrWUHVGQe0y7pUV0IiZnfU=";
 
   mypy-boto3-iam =
-    buildMypyBoto3Package "iam" "1.44.20"
-      "sha256-keqGCkc6a/f/ZnLdGwkp/qairPn42zMbp0Tvi6VvEw8=";
+    buildMypyBoto3Package "iam" "1.45.0"
+      "sha256-KZmN35HqpSCG2mFGaLTfkXS6uUuw0op4SDV7drOLQxA=";
 
   mypy-boto3-identitystore =
     buildMypyBoto3Package "identitystore" "1.44.1"
