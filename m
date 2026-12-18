From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 01/41] python3Packages.mypy-boto3-acm: 1.45.0 -> 1.45.2
Date: Fri, 18 Dec 2026 13:52:57 +0000
Message-ID: <604219.patch.5b227cfb7be9@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/5b227cfb7be9a619130e920da99683418013adce
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2ede94248a5b..e6ba0c8ad19c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -51,8 +51,8 @@ in
       "sha256-r8UbUjYlVhzmuPG7YutN2dpcvo+dUbYBlCrTf5RBEOA=";
 
   mypy-boto3-acm =
-    buildMypyBoto3Package "acm" "1.45.0"
-      "sha256-LM5SP+s3rYHKm/cJyAHroE2qsy4astDBToWtHsVtr4Y=";
+    buildMypyBoto3Package "acm" "1.45.2"
+      "sha256-G4liSssh5g1P/NEUtOlnHpH09MNRdIL5zTcWMYC+gPE=";
 
   mypy-boto3-acm-pca =
     buildMypyBoto3Package "acm-pca" "1.45.0"
