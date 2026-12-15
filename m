From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 001/100] python3Packages.mypy-boto3-codecatalyst: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:00 +0000
Message-ID: <602713.patch.c7359e6a964d@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/c7359e6a964d0a08c478e43379f81a70100b2bc6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 46f67529927f..37b54227e2e1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -267,8 +267,8 @@ in
       "sha256-7XntXDMOUcfegBLYsWnE0k6EcKiP5MUh9n1961hBPpA=";
 
   mypy-boto3-codecatalyst =
-    buildMypyBoto3Package "codecatalyst" "1.44.0"
-      "sha256-DJqr/sR5I1GxV53V5F3bckrU3e/D53TVs9wU2sIOHPg=";
+    buildMypyBoto3Package "codecatalyst" "1.45.0"
+      "sha256-2k38R6Nqe3xYAbml+OMGIiPUVLAfSInVj680r5JW3Tk=";
 
   mypy-boto3-codecommit =
     buildMypyBoto3Package "codecommit" "1.44.0"
