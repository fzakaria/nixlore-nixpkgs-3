From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 076/100] python3Packages.mypy-boto3-guardduty: 1.44.2 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:15 +0000
Message-ID: <602713.patch.57866398a793@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/57866398a793125a33c02051a5aa4c91535ba01c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4e94fc30697a..e2ca8f87e2a4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -590,8 +590,8 @@ in
       "sha256-6XdkJPhip7LTACN5S4gAMQlXhHLJO7FNnHsF8K+gOjc=";
 
   mypy-boto3-guardduty =
-    buildMypyBoto3Package "guardduty" "1.44.2"
-      "sha256-KBj7GVTPGu/ohl6KMe7ZltV20nHmw/4xsZIoYzQrwzk=";
+    buildMypyBoto3Package "guardduty" "1.45.0"
+      "sha256-Sg9Rzc+dgY7gqvTRFG0qyCxkW82CWV+8tcwfS6Fou+g=";
 
   mypy-boto3-health =
     buildMypyBoto3Package "health" "1.44.6"
