From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 25/41] python3Packages.mypy-boto3-sso-admin: 1.45.0 -> 1.45.3
Date: Fri, 18 Dec 2026 13:53:21 +0000
Message-ID: <604219.patch.18dfcff9927d@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/18dfcff9927d8c30d69927584467557a52170d87
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ea871053cf2b..2c64e3cafffc 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1310,8 +1310,8 @@ in
       "sha256-2YmY2DvEQ7TaLw7c3lqpvoNWPEwlSsZF5ULKXmt3nj8=";
 
   mypy-boto3-sso-admin =
-    buildMypyBoto3Package "sso-admin" "1.45.0"
-      "sha256-T1LM0XkMW+YVUHfHcogaAasMXVQb7dZ1l/sfweCovkg=";
+    buildMypyBoto3Package "sso-admin" "1.45.3"
+      "sha256-1sQm+FROSYHZiPpHvSfzocVjXN5+8IS1dsiw/EslAlg=";
 
   mypy-boto3-sso-oidc =
     buildMypyBoto3Package "sso-oidc" "1.45.0"
