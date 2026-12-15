From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.mypy-boto3-devops-guru: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:31 +0000
Message-ID: <602713.patch.28aa14679796@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/28aa146797962d941dc7094d4892fcf3dd2d34f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ed9587252f65..b70b45da9ebd 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -395,8 +395,8 @@ in
       "sha256-0jxWZULMor2aPeuCJ9jr4QwUd/9hfvJ6fgnJWd7/FJc=";
 
   mypy-boto3-devops-guru =
-    buildMypyBoto3Package "devops-guru" "1.44.0"
-      "sha256-BiEHs5iqoFooRFL+BqxTRDrBQgzWzzaMfMBlU+QqBN4=";
+    buildMypyBoto3Package "devops-guru" "1.45.0"
+      "sha256-le6KYFRkJuM4CBemHaoUkQ7116ffTvKNz9v9nQijfA4=";
 
   mypy-boto3-directconnect =
     buildMypyBoto3Package "directconnect" "1.44.1"
