From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.mypy-boto3-ecr: 1.44.15 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:45 +0000
Message-ID: <602713.patch.47f32687c100@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/47f32687c1003f049002b5509365567d0c636013
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 035bbac0628a..587fb30aa339 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -451,8 +451,8 @@ in
       "sha256-ZIeim8fRqyz59iydvNhrbpWI/GjU5pVjacc31hea7OQ=";
 
   mypy-boto3-ecr =
-    buildMypyBoto3Package "ecr" "1.44.15"
-      "sha256-jJQw3VLEznQWi2xyHDyyXr5mTFgN5p2iKXEBr0c0sWQ=";
+    buildMypyBoto3Package "ecr" "1.45.0"
+      "sha256-3RGwLs/BFdQUzTg3jZL5uJUrmnszk8b7FVzT6DJAZ1c=";
 
   mypy-boto3-ecr-public =
     buildMypyBoto3Package "ecr-public" "1.44.15"
