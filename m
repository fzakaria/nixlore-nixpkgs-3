From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 098/100] python3Packages.mypy-boto3-ivschat: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:37 +0000
Message-ID: <602713.patch.c6f01eec2ad6@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/c6f01eec2ad67c0bb0a0561ec2c13fcda1befc6d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c91854af1d92..964d28c19295 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -702,8 +702,8 @@ in
       "sha256-yzdoc6U20eHhu5yeX4DxmgwgqrQwEKH9q+nhJgqjzGE=";
 
   mypy-boto3-ivschat =
-    buildMypyBoto3Package "ivschat" "1.44.0"
-      "sha256-6ag+JfOaAgM3vDbulu/Hi/znT66v5wZUzdO6BP7Up6U=";
+    buildMypyBoto3Package "ivschat" "1.45.0"
+      "sha256-EIXwh48WZCIgPTJ3gGVH7P1/CzjRxTHK8xpCLH8tugA=";
 
   mypy-boto3-kafka =
     buildMypyBoto3Package "kafka" "1.44.7"
