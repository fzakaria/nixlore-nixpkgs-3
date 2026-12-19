From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 019/100] python3Packages.mypy-boto3-codedeploy: 1.45.0 -> 1.45.3
Date: Sat, 19 Dec 2026 09:39:22 +0000
Message-ID: <604580.patch.6277789fab14@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/6277789fab141e50c8c7540a7b0d4450d910b991
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 44d94031f107..40893b312aad 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -275,8 +275,8 @@ in
       "sha256-A22TWHd7d9aD1KWVxF8MwQ1rkdZzsLmXQlS+t0EmTFc=";
 
   mypy-boto3-codedeploy =
-    buildMypyBoto3Package "codedeploy" "1.45.0"
-      "sha256-sNHz03wnFSZUCpaLzwoP/uL123rEWNPizJnm4Iy3Fwk=";
+    buildMypyBoto3Package "codedeploy" "1.45.3"
+      "sha256-Q1oqPsjezFkkAxgq68djSF4DYUhK7lMY8WvZ5t6B4po=";
 
   mypy-boto3-codeguru-reviewer =
     buildMypyBoto3Package "codeguru-reviewer" "1.45.0"
