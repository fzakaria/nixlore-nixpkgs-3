From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.mypy-boto3-elasticbeanstalk: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:51 +0000
Message-ID: <602713.patch.d922f1ec3226@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/d922f1ec32261aa3b68dd6e19ab6aa94d5161fd9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1301b65da065..47321aa13c96 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -479,8 +479,8 @@ in
       "sha256-lC/N3q/ozKShpwanxpC30K+vO0wGOlrCPXqtiZCELcs=";
 
   mypy-boto3-elasticbeanstalk =
-    buildMypyBoto3Package "elasticbeanstalk" "1.44.0"
-      "sha256-fPNvA9k1Zx3sxRN3ETfrsOophp4JBYo3IOp9f3hrieQ=";
+    buildMypyBoto3Package "elasticbeanstalk" "1.45.0"
+      "sha256-BPdO5nPyYBpLsimvPlvoDje/HHqqqp+oapQg5osRg1k=";
 
   mypy-boto3-elastictranscoder =
     buildMypyBoto3Package "elastictranscoder" "1.42.3"
