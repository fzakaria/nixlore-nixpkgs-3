From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 010/100] python3Packages.mypy-boto3-cognito-identity: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:09 +0000
Message-ID: <602713.patch.75e9428e6e8b@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/75e9428e6e8bc80a2e71a9f843bc0dcb2866a60e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7904a46892fb..ad4b5cc6fee6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -307,8 +307,8 @@ in
       "sha256-BPOhejuUBfGDMQJbQK0Il3CddMzn2VFvx4NwJ/F4lSk=";
 
   mypy-boto3-cognito-identity =
-    buildMypyBoto3Package "cognito-identity" "1.44.0"
-      "sha256-tpBcm33XysDigsqEOphEtXQk7MEqBZnjWlZP8KiwBz8=";
+    buildMypyBoto3Package "cognito-identity" "1.45.0"
+      "sha256-tnZxRlI8K7FF1UuUlxsIY2e+NZhxMh+FIa2zIVQROyc=";
 
   mypy-boto3-cognito-idp =
     buildMypyBoto3Package "cognito-idp" "1.44.7"
