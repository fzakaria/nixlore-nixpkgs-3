From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.mypy-boto3-datasync: 1.44.1 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:27 +0000
Message-ID: <602713.patch.f8d545bdd80d@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/f8d545bdd80d1c1bb0dc0df1d14acd4bf26dde58
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e691ee84a00c..3ab5bd39043e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -379,8 +379,8 @@ in
       "sha256-GkFWzrqQmW9X9+HemLyuMproUX/imBpgXTnCsDkpA2w=";
 
   mypy-boto3-datasync =
-    buildMypyBoto3Package "datasync" "1.44.1"
-      "sha256-ox/QQ0hT4yFQE9UiI0H0zAQH0GQDSpvZnfKFIkTHr/g=";
+    buildMypyBoto3Package "datasync" "1.45.0"
+      "sha256-Ej/kzHKu3Z3SjFax7YN5fMvYWhjU45LU0DyeeuAI4Js=";
 
   mypy-boto3-dax =
     buildMypyBoto3Package "dax" "1.44.0"
