From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 14/41] python3Packages.mypy-boto3-lambda: 1.45.0 -> 1.45.2
Date: Fri, 18 Dec 2026 13:53:10 +0000
Message-ID: <604219.patch.9fb47632c098@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/9fb47632c098a5c911334856d79491aedc1957f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 8c06bbda61db..c99a2a7232e2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -766,8 +766,8 @@ in
       "sha256-UMA1UL4w9a0ux3wW8W8SubYOhmNY2h+1k8xuIAjask8=";
 
   mypy-boto3-lambda =
-    buildMypyBoto3Package "lambda" "1.45.0"
-      "sha256-qwmPJjs+q0hp9xjIobRJz8MSxezA2WCf9a9Zbp2j9Y4=";
+    buildMypyBoto3Package "lambda" "1.45.2"
+      "sha256-DXM3JkjJd5WiAyoWRRyBGOuHFoInPFIvpv8GkKLy4v8=";
 
   mypy-boto3-lex-models =
     buildMypyBoto3Package "lex-models" "1.45.0"
