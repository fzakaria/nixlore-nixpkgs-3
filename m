From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.mypy-boto3-databrew: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:24 +0000
Message-ID: <602713.patch.dcc55bd08ff1@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/dcc55bd08ff13aece170d2efe9643e63a4c01210
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 73c27ccac204..0346bad4db28 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -367,8 +367,8 @@ in
       "sha256-3Q83s4QhzI0XEQmIatumqbItUFO5+N2crH4rFK64HuA=";
 
   mypy-boto3-databrew =
-    buildMypyBoto3Package "databrew" "1.44.0"
-      "sha256-PgH6PmMLrYLMhEiYhvFJXwvc3rWuGGb6bZP7LshxP/Y=";
+    buildMypyBoto3Package "databrew" "1.45.0"
+      "sha256-qQZBLHvy7sbjPO4RBjMIbKqnmQPLBBjri4uQBBBVI7s=";
 
   mypy-boto3-dataexchange =
     buildMypyBoto3Package "dataexchange" "1.44.0"
