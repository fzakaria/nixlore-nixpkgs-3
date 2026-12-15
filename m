From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 002/100] python3Packages.mypy-boto3-codecommit: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:01 +0000
Message-ID: <602713.patch.de73a21070da@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/de73a21070dad5e6f4ef13516019d635202214a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 37b54227e2e1..9fabd4149349 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -271,8 +271,8 @@ in
       "sha256-2k38R6Nqe3xYAbml+OMGIiPUVLAfSInVj680r5JW3Tk=";
 
   mypy-boto3-codecommit =
-    buildMypyBoto3Package "codecommit" "1.44.0"
-      "sha256-8VguNmIjvDnA8yV3yscNCI41eLPsiFqqB7AAICv8rGc=";
+    buildMypyBoto3Package "codecommit" "1.45.0"
+      "sha256-A22TWHd7d9aD1KWVxF8MwQ1rkdZzsLmXQlS+t0EmTFc=";
 
   mypy-boto3-codedeploy =
     buildMypyBoto3Package "codedeploy" "1.44.1"
