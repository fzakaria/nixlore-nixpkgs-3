From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 36/41] python3Packages.mypy-boto3-workmail: 1.44.0 -> 1.45.0
Date: Fri, 18 Dec 2026 13:53:32 +0000
Message-ID: <604219.patch.ae08e047b550@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/ae08e047b55001f44040b609f5d612169ac23889
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5ed34f8ff9fc..f89d1f4e22c2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1414,8 +1414,8 @@ in
       "sha256-AgK4Xg1dloJmA+h4+mcBQQVTvYKjLCk5tPDbl/ItCVQ=";
 
   mypy-boto3-workmail =
-    buildMypyBoto3Package "workmail" "1.44.0"
-      "sha256-5dqAOl5R1D0d7GN1cMY1uHX22k/mPFIp4gVd4EVFGJw=";
+    buildMypyBoto3Package "workmail" "1.45.0"
+      "sha256-9AzZm5Wb/dPyhG/uThLkVAkQB7utkzx5wC+ZSjQKGH8=";
 
   mypy-boto3-workmailmessageflow =
     buildMypyBoto3Package "workmailmessageflow" "1.44.0"
