From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.mypy-boto3-ec2: 1.45.0 -> 1.45.2
Date: Sat, 19 Dec 2026 09:39:25 +0000
Message-ID: <604580.patch.6420e9bf3623@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/6420e9bf3623e658655ec85704fb0e22bf38a0f3
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 743a86bbaa7e..7deff7d248cf 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -443,8 +443,8 @@ in
       "sha256-HnNGmldE2iyY4EwLRGC+hi/ObDAK3j5JOfWM43yMhdE=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.45.0"
-      "sha256-CZ8bgiUSZTYrWpjmFyCMDbxy+RCIS/1KQNXFvOqKYME=";
+    buildMypyBoto3Package "ec2" "1.45.2"
+      "sha256-5yYdo8m1F1G5m5NL2lxQC2YemqM9XiYM3gHNeSRAFrQ=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.45.0"
