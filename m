From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 6/7] python3Packages.mypy-boto3-sagemaker: 1.45.4 -> 1.45.8
Date: Sat, 26 Dec 2026 10:41:51 +0000
Message-ID: <607595.patch.5b0a9bffb64a@nixpkgs.nixlore.dev>
In-Reply-To: <607595@nixpkgs.nixlore.dev>
References: <607595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607595/commits/5b0a9bffb64af2419168c5c81c0b3c19542c2320
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 56e4f2a86d51..1c6258c0fda4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1170,8 +1170,8 @@ in
       "sha256-NK91kpDqy99fC88oO38PA6o3y/dI1it+JwzEvCnG0xw=";
 
   mypy-boto3-sagemaker =
-    buildMypyBoto3Package "sagemaker" "1.45.4"
-      "sha256-0+e/LqXf84sxfaVIvya3SWSHkQYqPDfeJ+vmVh6PI3c=";
+    buildMypyBoto3Package "sagemaker" "1.45.8"
+      "sha256-lA/f4X6EXaKvVL28kQSM3+v05+Z8MOSHxX2SiPk7/Mw=";
 
   mypy-boto3-sagemaker-a2i-runtime =
     buildMypyBoto3Package "sagemaker-a2i-runtime" "1.45.0"
