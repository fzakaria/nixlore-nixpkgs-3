From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.mypy-boto3-sagemaker: 1.45.2 -> 1.45.4
Date: Mon, 21 Dec 2026 21:35:14 +0000
Message-ID: <605724.patch.27cf6701a7e8@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/27cf6701a7e8745715d8138409fcb35ff74cd7d1
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e2c4af614f06..4133b1b74e66 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1170,8 +1170,8 @@ in
       "sha256-NK91kpDqy99fC88oO38PA6o3y/dI1it+JwzEvCnG0xw=";
 
   mypy-boto3-sagemaker =
-    buildMypyBoto3Package "sagemaker" "1.45.2"
-      "sha256-UB12dY6XuNzSXYnHwevw+K15mvZdI4uBsUXrLWECXn8=";
+    buildMypyBoto3Package "sagemaker" "1.45.4"
+      "sha256-0+e/LqXf84sxfaVIvya3SWSHkQYqPDfeJ+vmVh6PI3c=";
 
   mypy-boto3-sagemaker-a2i-runtime =
     buildMypyBoto3Package "sagemaker-a2i-runtime" "1.45.0"
