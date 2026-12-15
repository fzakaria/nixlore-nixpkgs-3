From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 072/100] python3Packages.mypy-boto3-grafana: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:11 +0000
Message-ID: <602713.patch.7bbeb3cc238d@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/7bbeb3cc238d1908fb7824aef48ec692785a98cf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b5df6c45139a..ade8ac051da9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -574,8 +574,8 @@ in
     buildMypyBoto3Package "glue" "1.45.0"
       "sha256-zYjbMTVaujPHxYO6pmKKCbR0Wc7Nn0UQdMx2rmjQ7Ao=";
   mypy-boto3-grafana =
-    buildMypyBoto3Package "grafana" "1.44.0"
-      "sha256-Y7izWDvHFjzd1FaqzVaTohgDffB62ct1inGEJKQobhc=";
+    buildMypyBoto3Package "grafana" "1.45.0"
+      "sha256-Jh2FF4jJ/ALKfGkHG1pK42g0DFak+4aD4Rk3FMIQsAs=";
 
   mypy-boto3-greengrass =
     buildMypyBoto3Package "greengrass" "1.44.0"
