From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/5] python3Packages.mypy-boto3-ec2: 1.45.2 -> 1.45.7
Date: Wed, 23 Dec 2026 20:17:25 +0000
Message-ID: <606609.patch.9b9ade346748@nixpkgs.nixlore.dev>
In-Reply-To: <606609@nixpkgs.nixlore.dev>
References: <606609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606609/commits/9b9ade346748670252f7ae75cb6d920b2e63d1d3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6e0e20bedf96..9111e1492cf1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -443,8 +443,8 @@ in
       "sha256-HnNGmldE2iyY4EwLRGC+hi/ObDAK3j5JOfWM43yMhdE=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.45.2"
-      "sha256-5yYdo8m1F1G5m5NL2lxQC2YemqM9XiYM3gHNeSRAFrQ=";
+    buildMypyBoto3Package "ec2" "1.45.7"
+      "sha256-P6sxHwj4UYkB2glOGXXFFdUNBNB88PoAauvHRIB7tas=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.45.0"
