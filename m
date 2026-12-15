From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 007/100] python3Packages.mypy-boto3-codepipeline: 1.44.1 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:06 +0000
Message-ID: <602713.patch.204ff7ac59e2@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/204ff7ac59e2b6436d8ed84b7f6cbb45507985c0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ae5783214a9e..bfb76aa75a73 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -291,8 +291,8 @@ in
       "sha256-8EVQyeOQNzj4i9jY6ZjWZfzLpv53tbO0U9VI6dQAnfI=";
 
   mypy-boto3-codepipeline =
-    buildMypyBoto3Package "codepipeline" "1.44.1"
-      "sha256-1sxhDhpwG0cuJoVueYj/r0ZIM6FjUg09mmQEhgKVyMQ=";
+    buildMypyBoto3Package "codepipeline" "1.45.0"
+      "sha256-lzJ6OxRQW+mZW1B2Rf7PH3UofetPFGZdL9DWDUg8UC4=";
 
   mypy-boto3-codestar =
     buildMypyBoto3Package "codestar" "1.35.0"
