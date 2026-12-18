From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 04/41] python3Packages.mypy-boto3-cloudfront: 1.45.0 -> 1.45.3
Date: Fri, 18 Dec 2026 13:53:00 +0000
Message-ID: <604219.patch.13b9b29c2677@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/13b9b29c26770c78c4ec40561e68898b4e7b38a8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 697ca0cc9bf3..427817b52334 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -227,8 +227,8 @@ in
       "sha256-b+UG5/DicKxEW60MSg4NP7N1zYRVCf8+IsNYGbhKQcc=";
 
   mypy-boto3-cloudfront =
-    buildMypyBoto3Package "cloudfront" "1.45.0"
-      "sha256-DqzCYXjZVFwC41/wmNqHPLD32VzKfOLuOAdBhHO9NkU=";
+    buildMypyBoto3Package "cloudfront" "1.45.3"
+      "sha256-td1TTp4ZDRFlhkSTdMHgMSvs0zrh87owrglpf/gDGRg=";
 
   mypy-boto3-cloudhsm =
     buildMypyBoto3Package "cloudhsm" "1.45.0"
