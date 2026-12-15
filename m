From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 074/100] python3Packages.mypy-boto3-greengrassv2: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:13 +0000
Message-ID: <602713.patch.deead0edfeb4@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/deead0edfeb4fc1c0701bf068f5dd2bf25ae74e0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bef9cf925d5c..ad9b9fb387b9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -582,8 +582,8 @@ in
       "sha256-EEmo9cjP0YUDfuIEpvgUz3tgsVQc2VR19s97JGVMIRQ=";
 
   mypy-boto3-greengrassv2 =
-    buildMypyBoto3Package "greengrassv2" "1.44.0"
-      "sha256-l0ldyKL0+O+TJt+Zy6ya+YWkvqrEknp7+tXgCP8nqt8=";
+    buildMypyBoto3Package "greengrassv2" "1.45.0"
+      "sha256-GBPvkyIRCexDxw9ifrLiIMJVa5HsoEdS0IqPiaa9Jgo=";
 
   mypy-boto3-groundstation =
     buildMypyBoto3Package "groundstation" "1.44.20"
