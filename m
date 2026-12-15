From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 071/100] python3Packages.mypy-boto3-glue: 1.44.14 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:10 +0000
Message-ID: <602713.patch.3f51bad810b1@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/3f51bad810b17378a31a562dbfc3a2a2adab9b84
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 58998620f5cb..b5df6c45139a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -571,8 +571,8 @@ in
       "sha256-fpmmMEqkkkKEYAimBqPo0MoW9LeMQVMl1ZCFyNy3iOg=";
 
   mypy-boto3-glue =
-    buildMypyBoto3Package "glue" "1.44.14"
-      "sha256-lGX7yXN5sVF7l2fM9OJBMKFh9bvM/KLvORv33kFBuNg=";
+    buildMypyBoto3Package "glue" "1.45.0"
+      "sha256-zYjbMTVaujPHxYO6pmKKCbR0Wc7Nn0UQdMx2rmjQ7Ao=";
   mypy-boto3-grafana =
     buildMypyBoto3Package "grafana" "1.44.0"
       "sha256-Y7izWDvHFjzd1FaqzVaTohgDffB62ct1inGEJKQobhc=";
