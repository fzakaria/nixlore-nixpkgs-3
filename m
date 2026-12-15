From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 058/100] python3Packages.mypy-boto3-entityresolution: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:57 +0000
Message-ID: <602713.patch.1951aab05857@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/1951aab05857bc40cbb1fdd2fb34151a4e16cbe2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 99e5bf76ece9..318e1f03f847 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -507,8 +507,8 @@ in
       "sha256-bOynFQAuY43ig0LrX3+lMZOEK9F2Yn7xk1nWBzzQuHY=";
 
   mypy-boto3-entityresolution =
-    buildMypyBoto3Package "entityresolution" "1.44.0"
-      "sha256-q3GVLGdqADJYU+AnzerX2JFrILqe4uTlxBMubr7OJ9M=";
+    buildMypyBoto3Package "entityresolution" "1.45.0"
+      "sha256-EjGv8g1OVc2/rUs6r1waxTi4lAXtqTBA0YKoB+zU4i0=";
 
   mypy-boto3-es =
     buildMypyBoto3Package "es" "1.44.13"
