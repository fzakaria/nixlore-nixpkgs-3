From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/7] python3Packages.mypy-boto3-cognito-idp: 1.45.0 -> 1.45.8
Date: Sat, 26 Dec 2026 10:41:46 +0000
Message-ID: <607595.patch.cd72e731629c@nixpkgs.nixlore.dev>
In-Reply-To: <607595@nixpkgs.nixlore.dev>
References: <607595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607595/commits/cd72e731629c8991183a8eede8773eb6f02d506f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ad16450276c1..b3c2b9022cbc 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -311,8 +311,8 @@ in
       "sha256-tnZxRlI8K7FF1UuUlxsIY2e+NZhxMh+FIa2zIVQROyc=";
 
   mypy-boto3-cognito-idp =
-    buildMypyBoto3Package "cognito-idp" "1.45.0"
-      "sha256-dkMja1rYSJ6WVjhpk6ow8HurKq+I1Z6YZBTg1J+As64=";
+    buildMypyBoto3Package "cognito-idp" "1.45.8"
+      "sha256-B6C6qRAMwFziw8p1Mh41p84zQDYz21p4tNetJp7cDeo=";
 
   mypy-boto3-cognito-sync =
     buildMypyBoto3Package "cognito-sync" "1.45.0"
