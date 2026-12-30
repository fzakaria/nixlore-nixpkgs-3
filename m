From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 8/9] python3Packages.mypy-boto3-mgn: 1.45.0 -> 1.45.10
Date: Wed, 30 Dec 2026 08:51:28 +0000
Message-ID: <609342.patch.aae87ca10999@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/aae87ca1099914e16149e08242a79517c879cf1a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3df89f73852f..c5959296ebc8 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -906,8 +906,8 @@ in
       "sha256-i/urJ0prOn68n+FXCQsBI/2sqgopuTQtDqdPGpIc01I=";
 
   mypy-boto3-mgn =
-    buildMypyBoto3Package "mgn" "1.45.0"
-      "sha256-gDF54nU4+MpJNhmbVp2MP7clzYuRpvt/Uq6VPdYNXg8=";
+    buildMypyBoto3Package "mgn" "1.45.10"
+      "sha256-mu4oLfmpz9kaOzjUEqEvDR3Mg+Xn80pOe5la1ryS84w=";
 
   mypy-boto3-migration-hub-refactor-spaces =
     buildMypyBoto3Package "migration-hub-refactor-spaces" "1.45.0"
