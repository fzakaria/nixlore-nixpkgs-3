From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 044/100] python3Packages.mypy-boto3-ec2: 1.44.23 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:43 +0000
Message-ID: <602713.patch.daa2d3a4d901@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/daa2d3a4d901c41cdfa66be01495da043597bb99
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 80f7387f7d37..1b175131baeb 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -443,8 +443,8 @@ in
       "sha256-HnNGmldE2iyY4EwLRGC+hi/ObDAK3j5JOfWM43yMhdE=";
 
   mypy-boto3-ec2 =
-    buildMypyBoto3Package "ec2" "1.44.23"
-      "sha256-ax108u7+Q3mJM4auDtlQfSk/7d8/ZNRriwoM11ZQpRw=";
+    buildMypyBoto3Package "ec2" "1.45.0"
+      "sha256-CZ8bgiUSZTYrWpjmFyCMDbxy+RCIS/1KQNXFvOqKYME=";
 
   mypy-boto3-ec2-instance-connect =
     buildMypyBoto3Package "ec2-instance-connect" "1.44.0"
