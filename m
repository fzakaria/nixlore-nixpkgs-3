From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 043/100] python3Packages.mypy-boto3-ebs: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:42 +0000
Message-ID: <602713.patch.a5a3229f1585@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a5a3229f1585649d7a6548d3a5e0428d7419cfe5
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d659992ef779..80f7387f7d37 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -439,8 +439,8 @@ in
       "sha256-3embFx46vSFcKbICnw4Y1L9LLZ2KN5hX9xVJFpFzglg=";
 
   mypy-boto3-ebs =
-    buildMypyBoto3Package "ebs" "1.44.0"
-      "sha256-8bU5bePN3fhzl37c+bCBBST10W5YVatCle+ckcXV74I=";
+    buildMypyBoto3Package "ebs" "1.45.0"
+      "sha256-HnNGmldE2iyY4EwLRGC+hi/ObDAK3j5JOfWM43yMhdE=";
 
   mypy-boto3-ec2 =
     buildMypyBoto3Package "ec2" "1.44.23"
