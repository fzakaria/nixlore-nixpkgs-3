From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 05/41] python3Packages.mypy-boto3-codebuild: 1.45.0 -> 1.45.2
Date: Fri, 18 Dec 2026 13:53:01 +0000
Message-ID: <604219.patch.1ef920d9efcd@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/1ef920d9efcde2627f6c163a2e05c37036b0e083
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 427817b52334..44d94031f107 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -263,8 +263,8 @@ in
       "sha256-mJQf2RBBpWqBkIaX7C2krK+lxuS1Z+MSvgVPBk3+HHw=";
 
   mypy-boto3-codebuild =
-    buildMypyBoto3Package "codebuild" "1.45.0"
-      "sha256-7XntXDMOUcfegBLYsWnE0k6EcKiP5MUh9n1961hBPpA=";
+    buildMypyBoto3Package "codebuild" "1.45.2"
+      "sha256-ciCIDBn9t7a729E1BPjjXvLK/yZA97uDcmgYCeeNr3s=";
 
   mypy-boto3-codecatalyst =
     buildMypyBoto3Package "codecatalyst" "1.45.0"
