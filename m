From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/9] python3Packages.mypy-boto3-sagemaker: 1.45.8 -> 1.45.9
Date: Wed, 30 Dec 2026 08:51:24 +0000
Message-ID: <609342.patch.643fabf34d43@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/643fabf34d437b5ae0393d633360d90c92f1656e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 799e02e09a61..c2b7ea673bc1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1170,8 +1170,8 @@ in
       "sha256-NK91kpDqy99fC88oO38PA6o3y/dI1it+JwzEvCnG0xw=";
 
   mypy-boto3-sagemaker =
-    buildMypyBoto3Package "sagemaker" "1.45.8"
-      "sha256-lA/f4X6EXaKvVL28kQSM3+v05+Z8MOSHxX2SiPk7/Mw=";
+    buildMypyBoto3Package "sagemaker" "1.45.9"
+      "sha256-yDSt8Xz821KU2yuZlwFJxekqheBm2SDHeRVgwws+8pw=";
 
   mypy-boto3-sagemaker-a2i-runtime =
     buildMypyBoto3Package "sagemaker-a2i-runtime" "1.45.0"
