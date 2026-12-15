From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 077/100] python3Packages.mypy-boto3-health: 1.44.6 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:16 +0000
Message-ID: <602713.patch.a38ec7a0b162@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a38ec7a0b1622dd5c0d0339039241d320aec8326
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e2ca8f87e2a4..8c18dbe7b76b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -594,8 +594,8 @@ in
       "sha256-Sg9Rzc+dgY7gqvTRFG0qyCxkW82CWV+8tcwfS6Fou+g=";
 
   mypy-boto3-health =
-    buildMypyBoto3Package "health" "1.44.6"
-      "sha256-2nLBQuAO8n7pyEOwC8TtVJavmTleykKJS0w+DSSG+qk=";
+    buildMypyBoto3Package "health" "1.45.0"
+      "sha256-XvGu014MMvEcyIKXDNSXu/3MaRA1pZVEkYLKlqnJz2Y=";
 
   mypy-boto3-healthlake =
     buildMypyBoto3Package "healthlake" "1.44.22"
