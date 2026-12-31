From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/4] python3Packages.mypy-boto3-emr-containers: 1.45.0 -> 1.45.11
Date: Thu, 31 Dec 2026 13:41:51 +0000
Message-ID: <609835.patch.d7eb60865410@nixpkgs.nixlore.dev>
In-Reply-To: <609835@nixpkgs.nixlore.dev>
References: <609835@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609835/commits/d7eb60865410c744475a36c0c05d572ae16f85b1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d181bf4d2a3d..e7afc5562437 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -499,8 +499,8 @@ in
       "sha256-WAsfn7GLGar+0SKqTj61lQWuazdfUCEbEE0j6Tq2W2c=";
 
   mypy-boto3-emr-containers =
-    buildMypyBoto3Package "emr-containers" "1.45.0"
-      "sha256-oc2zMJHmNcbw0AJWahLdD4O3GHPCMw40a9PIEPpzaAo=";
+    buildMypyBoto3Package "emr-containers" "1.45.11"
+      "sha256-/pu1yHFkRFMruKViB6Gkm4GRYi33fYet/mRouA9MkXM=";
 
   mypy-boto3-emr-serverless =
     buildMypyBoto3Package "emr-serverless" "1.45.0"
