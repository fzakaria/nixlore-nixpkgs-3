From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.mypy-boto3-workmailmessageflow: 1.44.0 -> 1.45.0
Date: Sat, 19 Dec 2026 09:39:53 +0000
Message-ID: <604580.patch.b172f4686952@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/b172f46869522e05b1475f7a0bf8a0f0d940f93a
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f89d1f4e22c2..7617a8eefa6f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1418,8 +1418,8 @@ in
       "sha256-9AzZm5Wb/dPyhG/uThLkVAkQB7utkzx5wC+ZSjQKGH8=";
 
   mypy-boto3-workmailmessageflow =
-    buildMypyBoto3Package "workmailmessageflow" "1.44.0"
-      "sha256-OmwRbATIB6dG3GsZRb3pMrcv2xXbcoxSLqFVXgRLoAc=";
+    buildMypyBoto3Package "workmailmessageflow" "1.45.0"
+      "sha256-AaHFaLhBzjTjCCzohGiuMpGnJgmr8OKAJGX4qT48RB4=";
 
   mypy-boto3-workspaces =
     buildMypyBoto3Package "workspaces" "1.44.20"
