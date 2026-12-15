From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 038/100] python3Packages.mypy-boto3-docdb-elastic: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:37 +0000
Message-ID: <602713.patch.11b113dfa90f@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/11b113dfa90feaec0c74fb15441a6bcb8501f86c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index edc3c4795dc6..d7d210bbe8b6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -419,8 +419,8 @@ in
       "sha256-r9fBRmRqSgQ4+h5zFX8gNPDQ+rthN9KUntasEpwtFjE=";
 
   mypy-boto3-docdb-elastic =
-    buildMypyBoto3Package "docdb-elastic" "1.44.0"
-      "sha256-CnZV3A9UbznjvjtYIqBaES/vjeALzH+I20ul0018NqA=";
+    buildMypyBoto3Package "docdb-elastic" "1.45.0"
+      "sha256-sU46KfGJgw57UUoL8k8n0ge13aCLWuPfIzAAdk8parg=";
 
   mypy-boto3-drs =
     buildMypyBoto3Package "drs" "1.44.16"
