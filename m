From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/7] python3Packages.mypy-boto3-ec2: 1.45.7 -> 1.45.8
Date: Sat, 26 Dec 2026 10:41:47 +0000
Message-ID: <607595.patch.c5979e10e6db@nixpkgs.nixlore.dev>
In-Reply-To: <607595@nixpkgs.nixlore.dev>
References: <607595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607595/commits/c5979e10e6db0c9f3a8a95a2ccd831a0e9987ff6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b3c2b9022cbc..fd4ff47ce4a4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -443,8 +443,8 @@ in
       "sha256-HnNGmldE2iyY4EwLRGC+hi/ObDAK3j5JOfWM43yMhdE=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.45.7"
-      "sha256-P6sxHwj4UYkB2glOGXXFFdUNBNB88PoAauvHRIB7tas=";
+    buildMypyBoto3Package "ec2" "1.45.8"
+      "sha256-26mjQ+XT2H58+72Hr9oOoU0+EyGJfIqw0RHpmFRRvWE=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.45.0"
