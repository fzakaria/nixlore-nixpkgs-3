From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 31/41] python3Packages.mypy-boto3-waf-regional: 1.44.0 -> 1.45.0
Date: Fri, 18 Dec 2026 13:53:27 +0000
Message-ID: <604219.patch.f10c4b9143ba@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/f10c4b9143baeb73ef4d3c73843ef2cb48f1ab32
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7e7e0a9c9550..5e79601d2666 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1390,8 +1390,8 @@ in
       "sha256-+iGc3ELNN0PehZR+DrJsgjpnV8lMGz22wEWwXDSap08=";
 
   mypy-boto3-waf-regional =
-    buildMypyBoto3Package "waf-regional" "1.44.0"
-      "sha256-w9vJJlz7d/O/igNLx9lAb0uQBMxJaJt2Qq336nvfrBk=";
+    buildMypyBoto3Package "waf-regional" "1.45.0"
+      "sha256-pJX/W2v1Hoao37mQaqHs0v7NYiuvuGwlAnnKxL9k4SE=";
 
   mypy-boto3-wafv2 =
     buildMypyBoto3Package "wafv2" "1.44.16"
