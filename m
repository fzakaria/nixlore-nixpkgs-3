From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 078/100] python3Packages.mypy-boto3-healthlake: 1.44.22 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:17 +0000
Message-ID: <602713.patch.621d31dda68f@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/621d31dda68fced4d3b78b3e301e3c71d4147088
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 8c18dbe7b76b..f9204a512b0f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -598,8 +598,8 @@ in
       "sha256-XvGu014MMvEcyIKXDNSXu/3MaRA1pZVEkYLKlqnJz2Y=";
 
   mypy-boto3-healthlake =
-    buildMypyBoto3Package "healthlake" "1.44.22"
-      "sha256-k2WkqEhGnJ+8umCwAg/JM86R7WBLNfKkA/x8LLXU34Y=";
+    buildMypyBoto3Package "healthlake" "1.45.0"
+      "sha256-OojnrgSbZXz7xl6/IXRgSwrWUHVGQe0y7pUV0IiZnfU=";
 
   mypy-boto3-iam =
     buildMypyBoto3Package "iam" "1.44.20"
