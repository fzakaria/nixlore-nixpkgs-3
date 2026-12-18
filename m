From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 02/41] python3Packages.mypy-boto3-appstream: 1.45.0 -> 1.45.1
Date: Fri, 18 Dec 2026 13:52:58 +0000
Message-ID: <604219.patch.8e1118d8e834@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/8e1118d8e834374474751055daedcd9d560c1625
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e6ba0c8ad19c..fd04afdf6084 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -127,8 +127,8 @@ in
       "sha256-Ent6tHxktiStvix7PUA3ZH1quI06k5tY0T9wpZQZx2c=";
 
   mypy-boto3-appstream =
-    buildMypyBoto3Package "appstream" "1.45.0"
-      "sha256-hhSaDP88cP9fxhehfgLHv5nZI2yeb1iw6RUKK0+VDsg=";
+    buildMypyBoto3Package "appstream" "1.45.1"
+      "sha256-ShcJCOA1hN1/qXgOooDNDYScy/JWM5AtUQmzFwKw6N8=";
 
   mypy-boto3-appsync =
     buildMypyBoto3Package "appsync" "1.45.0"
