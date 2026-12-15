From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 040/100] python3Packages.mypy-boto3-ds: 1.44.1 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:39 +0000
Message-ID: <602713.patch.2ff68ddef69a@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/2ff68ddef69a228f7dfc8e24645aa72ee56bd0f4
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 8900421a5eec..b21bdb1c8615 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -427,8 +427,8 @@ in
       "sha256-yDo0j5m6ywUfT+vYcxfB03xGUcGwere3xlWzWlbiR3c=";
 
   mypy-boto3-ds =
-    buildMypyBoto3Package "ds" "1.44.1"
-      "sha256-YwIUjyMW933IO7GYORCFW6Bw1ZE0HduXEoVPQSwmSwQ=";
+    buildMypyBoto3Package "ds" "1.45.0"
+      "sha256-AnvjdLpVKp0UpGX3tgApj7yGTR1yXViRW54LNOqzbIs=";
 
   mypy-boto3-dynamodb =
     buildMypyBoto3Package "dynamodb" "1.44.0"
