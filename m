From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.mypy-boto3-elasticache: 1.44.5 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:50 +0000
Message-ID: <602713.patch.12d0b06ec8cc@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/12d0b06ec8cc6b3d76aa96421e10d41b38da68a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 769460a53a9c..1301b65da065 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -475,8 +475,8 @@ in
       "sha256-duU3LIeW3FNiplVmduZsNXBoDK7vbO6ecrBt1Y7C9rU=";
 
   mypy-boto3-elasticache =
-    buildMypyBoto3Package "elasticache" "1.44.5"
-      "sha256-9rHF5XiXJszLq8B98RLHPfoZ8f8Gxv9GTul4MGcuLLw=";
+    buildMypyBoto3Package "elasticache" "1.45.0"
+      "sha256-lC/N3q/ozKShpwanxpC30K+vO0wGOlrCPXqtiZCELcs=";
 
   mypy-boto3-elasticbeanstalk =
     buildMypyBoto3Package "elasticbeanstalk" "1.44.0"
