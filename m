From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 053/100] python3Packages.mypy-boto3-xray: 1.44.0 -> 1.45.0
Date: Sat, 19 Dec 2026 09:39:56 +0000
Message-ID: <604580.patch.3cb57f620b5e@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/3cb57f620b5e6d939bc536b1af0613eae386dd44
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7df8429ed87b..19a280fc3a35 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1430,6 +1430,6 @@ in
       "sha256-B0SIQqRaTvdMXMr/5Lzuwwl1SCmg+SSpDeEwjREDdFY=";
 
   mypy-boto3-xray =
-    buildMypyBoto3Package "xray" "1.44.0"
-      "sha256-JWMEd/9xNxYIrSWC8RRYlHDBhobKMuhVTDGlqJ7SP7w=";
+    buildMypyBoto3Package "xray" "1.45.0"
+      "sha256-h7bJJ2stUiA7BbN/CA+9UiwSrOIm0/lZhqwFuYJ9IMY=";
 }
