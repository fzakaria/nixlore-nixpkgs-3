From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 099/100] python3Packages.mypy-boto3-kafka: 1.44.7 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:38 +0000
Message-ID: <602713.patch.2bfa74c91cb6@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/2bfa74c91cb6dbf4cfd4900f0674188cca85391e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 964d28c19295..4731ae2017e0 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -706,8 +706,8 @@ in
       "sha256-EIXwh48WZCIgPTJ3gGVH7P1/CzjRxTHK8xpCLH8tugA=";
 
   mypy-boto3-kafka =
-    buildMypyBoto3Package "kafka" "1.44.7"
-      "sha256-+IgboHaaIB8NVLk1UvpFvrVCVEvEtUSYoVLXYy//Eso=";
+    buildMypyBoto3Package "kafka" "1.45.0"
+      "sha256-AkpQOOkIOsEWZzJ0ZOp/QNJO0Rit6sESSvbeP8WEHvk=";
 
   mypy-boto3-kafkaconnect =
     buildMypyBoto3Package "kafkaconnect" "1.44.0"
