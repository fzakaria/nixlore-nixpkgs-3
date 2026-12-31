From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/4] python3Packages.mypy-boto3-sagemaker: 1.45.9 -> 1.45.11
Date: Thu, 31 Dec 2026 13:41:52 +0000
Message-ID: <609835.patch.13c05abec124@nixpkgs.nixlore.dev>
In-Reply-To: <609835@nixpkgs.nixlore.dev>
References: <609835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609835/commits/13c05abec1246fabd791ff10d14fdd6377d4555c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e7afc5562437..17a0e7ae65f9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1170,8 +1170,8 @@ in
       "sha256-NK91kpDqy99fC88oO38PA6o3y/dI1it+JwzEvCnG0xw=";
 
   mypy-boto3-sagemaker =
-    buildMypyBoto3Package "sagemaker" "1.45.9"
-      "sha256-yDSt8Xz821KU2yuZlwFJxekqheBm2SDHeRVgwws+8pw=";
+    buildMypyBoto3Package "sagemaker" "1.45.11"
+      "sha256-GC5cWXTp0v5l6ry9phY/8q1fcoTTBIpI4EJ1FClac7o=";
 
   mypy-boto3-sagemaker-a2i-runtime =
     buildMypyBoto3Package "sagemaker-a2i-runtime" "1.45.0"
