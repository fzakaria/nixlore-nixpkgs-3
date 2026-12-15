From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 034/100] python3Packages.mypy-boto3-discovery: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:33 +0000
Message-ID: <602713.patch.ca0ff37a00f0@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/ca0ff37a00f062f7b2eb76f3bb54539d3bd8584e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 562e099c1254..de4ccb1828da 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -403,8 +403,8 @@ in
       "sha256-Ultf1qkrxPRS9dI8vf6dkKo9Bq0e13gdd0VE8ievSlU=";
 
   mypy-boto3-discovery =
-    buildMypyBoto3Package "discovery" "1.44.0"
-      "sha256-u6i3fJH4Yrq184pZaSu0yTmMoX/M1klPvAcU0JKalFQ=";
+    buildMypyBoto3Package "discovery" "1.45.0"
+      "sha256-ouTE8QkK2s3TAT3CNGSDtw93zXV7hKv9BB+CbZbRzcY=";
 
   mypy-boto3-dlm =
     buildMypyBoto3Package "dlm" "1.44.16"
