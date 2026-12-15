From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 073/100] python3Packages.mypy-boto3-greengrass: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:12 +0000
Message-ID: <602713.patch.825e9b2b8386@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/825e9b2b838626973c647cdc249206c72a3f404b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ade8ac051da9..bef9cf925d5c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -578,8 +578,8 @@ in
       "sha256-Jh2FF4jJ/ALKfGkHG1pK42g0DFak+4aD4Rk3FMIQsAs=";
 
   mypy-boto3-greengrass =
-    buildMypyBoto3Package "greengrass" "1.44.0"
-      "sha256-JHPwrgS2BtTucVFihAYyCt4f8DMun+h2KYV9iL2A5zE=";
+    buildMypyBoto3Package "greengrass" "1.45.0"
+      "sha256-EEmo9cjP0YUDfuIEpvgUz3tgsVQc2VR19s97JGVMIRQ=";
 
   mypy-boto3-greengrassv2 =
     buildMypyBoto3Package "greengrassv2" "1.44.0"
