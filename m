From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 041/100] python3Packages.mypy-boto3-dynamodb: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:40 +0000
Message-ID: <602713.patch.41f2f20b6d5d@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/41f2f20b6d5d302bf6e34ea93c9cb0ac4fbb14a1
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b21bdb1c8615..b2ed73cf8ebc 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -431,8 +431,8 @@ in
       "sha256-AnvjdLpVKp0UpGX3tgApj7yGTR1yXViRW54LNOqzbIs=";
 
   mypy-boto3-dynamodb =
-    buildMypyBoto3Package "dynamodb" "1.44.0"
-      "sha256-P9YZj6nraYkZwctmazqfMU0rbyJYw5IahKK+89R/Ldk=";
+    buildMypyBoto3Package "dynamodb" "1.45.0"
+      "sha256-9r4R9z0lTZNiMEhFQPnRzcMJFnoZ9DAK3djnbCjFuAo=";
 
   mypy-boto3-dynamodbstreams =
     buildMypyBoto3Package "dynamodbstreams" "1.44.4"
