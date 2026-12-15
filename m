From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 061/100] python3Packages.mypy-boto3-firehose: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:00 +0000
Message-ID: <602713.patch.55ca68ba7bf7@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/55ca68ba7bf73f0b3f89e1b3df2b46c8f1654e13
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 000171e2a6ef..0c02701a9c35 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -531,8 +531,8 @@ in
       "sha256-bPKKphp64m4s7ceo0ypSfyqY/AGzqFkIWQksqDIRLSM=";
 
   mypy-boto3-firehose =
-    buildMypyBoto3Package "firehose" "1.44.0"
-      "sha256-lrvrYopThGYoQ2sHv99ZmfyLbVpcxpcnA5ZqyVyP70M=";
+    buildMypyBoto3Package "firehose" "1.45.0"
+      "sha256-HBtbYK+EZm4rq9j6MPwW6R7G3stBgaXoFffyrp8mi/Y=";
 
   mypy-boto3-fis =
     buildMypyBoto3Package "fis" "1.44.0"
