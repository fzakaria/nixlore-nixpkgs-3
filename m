From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 012/100] python3Packages.mypy-boto3-cognito-sync: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:11 +0000
Message-ID: <602713.patch.791e9a97defe@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/791e9a97defe90a086d9de7ca961dc25e01cbe51
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6408d0560fa9..dbdc64377f93 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -315,8 +315,8 @@ in
       "sha256-dkMja1rYSJ6WVjhpk6ow8HurKq+I1Z6YZBTg1J+As64=";
 
   mypy-boto3-cognito-sync =
-    buildMypyBoto3Package "cognito-sync" "1.44.0"
-      "sha256-9vJaTcwk6tugP5nXWLTYAVqeHcXO468HusAaHhYd2+I=";
+    buildMypyBoto3Package "cognito-sync" "1.45.0"
+      "sha256-CGViv3bfAo51zeKuTbP5oGnFe3T2vjAazLtbDDzJ9IU=";
 
   mypy-boto3-comprehend =
     buildMypyBoto3Package "comprehend" "1.44.1"
