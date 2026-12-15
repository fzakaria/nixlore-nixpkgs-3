From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 042/100] python3Packages.mypy-boto3-dynamodbstreams: 1.44.4 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:41 +0000
Message-ID: <602713.patch.a60c6335db1a@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a60c6335db1ac02d255011867acc4fb3e54a1d09
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b2ed73cf8ebc..d659992ef779 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -435,8 +435,8 @@ in
       "sha256-9r4R9z0lTZNiMEhFQPnRzcMJFnoZ9DAK3djnbCjFuAo=";
 
   mypy-boto3-dynamodbstreams =
-    buildMypyBoto3Package "dynamodbstreams" "1.44.4"
-      "sha256-B8LaY/y9Z0tp+DjnPyO6fAkNWSIBSd7t6z+FWG5kz8w=";
+    buildMypyBoto3Package "dynamodbstreams" "1.45.0"
+      "sha256-3embFx46vSFcKbICnw4Y1L9LLZ2KN5hX9xVJFpFzglg=";
 
   mypy-boto3-ebs =
     buildMypyBoto3Package "ebs" "1.44.0"
