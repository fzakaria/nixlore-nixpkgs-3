From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.mypy-boto3-cur: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:22 +0000
Message-ID: <602713.patch.146d24ac77f1@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/146d24ac77f1ad17af8fe13169185fae7fc7550a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4e6340a99cb1..66fd85240706 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -359,8 +359,8 @@ in
       "sha256-3khOijJyGBVjtKlrQRor9NOzT5x6pRuPJ8aPKyeP38s=";
 
   mypy-boto3-cur =
-    buildMypyBoto3Package "cur" "1.44.0"
-      "sha256-bSi5O0X+E8QhoKlKkT4CMOlmcc/SGlzxFxSwgmf4Raw=";
+    buildMypyBoto3Package "cur" "1.45.0"
+      "sha256-9ufNz/nx41mV/cKrLjdcEX/6zE1KE9K3YzQcOJZ+eU4=";
 
   mypy-boto3-customer-profiles =
     buildMypyBoto3Package "customer-profiles" "1.44.19"
