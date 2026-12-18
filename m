From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 32/41] python3Packages.mypy-boto3-wafv2: 1.44.16 -> 1.45.0
Date: Fri, 18 Dec 2026 13:53:28 +0000
Message-ID: <604219.patch.5626c76aedb5@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/5626c76aedb5b146199cb7fedc09bb2d7da7a231
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5e79601d2666..56c89f4632f3 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1394,8 +1394,8 @@ in
       "sha256-pJX/W2v1Hoao37mQaqHs0v7NYiuvuGwlAnnKxL9k4SE=";
 
   mypy-boto3-wafv2 =
-    buildMypyBoto3Package "wafv2" "1.44.16"
-      "sha256-0f2S1jWUMJbkdDsw3DfMqsgwP3+jq9LCv5TT5ZBybAo=";
+    buildMypyBoto3Package "wafv2" "1.45.0"
+      "sha256-vsL12pwrG0A1T/tmBf/uySZiadnVY9T04/Yw7NQ7OV8=";
 
   mypy-boto3-wellarchitected =
     buildMypyBoto3Package "wellarchitected" "1.44.4"
