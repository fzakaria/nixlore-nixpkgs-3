From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 049/100] python3Packages.mypy-boto3-efs: 1.44.19 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:48 +0000
Message-ID: <602713.patch.9ae7d46006fc@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/9ae7d46006fcea97f6b2f99d665e4b61556dfda4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fed6ece6cc55..9a1c43812b9b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -463,8 +463,8 @@ in
       "sha256-tzMaCyi3ImWLYYw404ogUd/Dw0TFmS9u3XSED/7LAh4=";
 
   mypy-boto3-efs =
-    buildMypyBoto3Package "efs" "1.44.19"
-      "sha256-j0g+9OE1tK38IyptINdZ2V/UK8uOnfpBmq/j0pGhhSo=";
+    buildMypyBoto3Package "efs" "1.45.0"
+      "sha256-GvpnIL61GASTklKTFqlUsmBWCcZulLDiopb6VldC2Ck=";
 
   mypy-boto3-eks =
     buildMypyBoto3Package "eks" "1.44.22"
