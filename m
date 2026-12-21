From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.mypy-boto3-cloudformation: 1.45.0 -> 1.45.4
Date: Mon, 21 Dec 2026 21:35:12 +0000
Message-ID: <605724.patch.c5f28e6de728@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/c5f28e6de728faed0dcf91284efd25c1c0e48198
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 19a280fc3a35..ee62da4f52f4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -223,8 +223,8 @@ in
       "sha256-RLs9o+ADOzY2iC1U9btcxxP4Pw2R35dRSxsXyaKMKuk=";
 
   mypy-boto3-cloudformation =
-    buildMypyBoto3Package "cloudformation" "1.45.0"
-      "sha256-b+UG5/DicKxEW60MSg4NP7N1zYRVCf8+IsNYGbhKQcc=";
+    buildMypyBoto3Package "cloudformation" "1.45.4"
+      "sha256-5Hd+BZrnnGDHF+2jRAXh1LwQ+YzpN8nHQqA4HYGQz0s=";
 
   mypy-boto3-cloudfront =
     buildMypyBoto3Package "cloudfront" "1.45.3"
