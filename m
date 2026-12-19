From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 052/100] python3Packages.mypy-boto3-workspaces-web: 1.44.0 -> 1.45.0
Date: Sat, 19 Dec 2026 09:39:55 +0000
Message-ID: <604580.patch.3a1bea3c7a41@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/3a1bea3c7a416f8b4af4d0ef1325ece69fb21faf
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 587228b9d514..7df8429ed87b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1426,8 +1426,8 @@ in
       "sha256-aN8dj0Jzf/bu4jFRsIeHLoi19ElcNG1NkhinwtHjZ/E=";
 
   mypy-boto3-workspaces-web =
-    buildMypyBoto3Package "workspaces-web" "1.44.0"
-      "sha256-I6vZwP2I0qYfbGtl4hs+qL9IK+bJsQokQIL+dtCb284=";
+    buildMypyBoto3Package "workspaces-web" "1.45.0"
+      "sha256-B0SIQqRaTvdMXMr/5Lzuwwl1SCmg+SSpDeEwjREDdFY=";
 
   mypy-boto3-xray =
     buildMypyBoto3Package "xray" "1.44.0"
