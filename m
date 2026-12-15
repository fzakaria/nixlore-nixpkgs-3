From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 026/100] python3Packages.mypy-boto3-dataexchange: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:25 +0000
Message-ID: <602713.patch.4a2655ae10c7@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/4a2655ae10c7ebbc8071f0e1ca6456d84140ee22
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0346bad4db28..8977af09a731 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -371,8 +371,8 @@ in
       "sha256-qQZBLHvy7sbjPO4RBjMIbKqnmQPLBBjri4uQBBBVI7s=";
 
   mypy-boto3-dataexchange =
-    buildMypyBoto3Package "dataexchange" "1.44.0"
-      "sha256-L4ghjLUYPnNJTzrp1q0ABzOlpsdV/qv3qqF6RFCHAOU=";
+    buildMypyBoto3Package "dataexchange" "1.45.0"
+      "sha256-OYPkr5cXY6sVXVqoFrnkp1ZQMN2+z952xxGRw24F7sg=";
 
   mypy-boto3-datapipeline =
     buildMypyBoto3Package "datapipeline" "1.44.0"
