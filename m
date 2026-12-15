From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 056/100] python3Packages.mypy-boto3-emr-containers: 1.44.14 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:55 +0000
Message-ID: <602713.patch.8e576289ef8f@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/8e576289ef8f6c62ac3d9b1a475b97dfbd83a95f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7bdc09074ce5..af8caeaaf0ce 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -499,8 +499,8 @@ in
       "sha256-WAsfn7GLGar+0SKqTj61lQWuazdfUCEbEE0j6Tq2W2c=";
 
   mypy-boto3-emr-containers =
-    buildMypyBoto3Package "emr-containers" "1.44.14"
-      "sha256-RDR3tAm5KNQ2AgsbEdNwcvO5aYrPQxtEW+8WJMUvryw=";
+    buildMypyBoto3Package "emr-containers" "1.45.0"
+      "sha256-oc2zMJHmNcbw0AJWahLdD4O3GHPCMw40a9PIEPpzaAo=";
 
   mypy-boto3-emr-serverless =
     buildMypyBoto3Package "emr-serverless" "1.44.4"
