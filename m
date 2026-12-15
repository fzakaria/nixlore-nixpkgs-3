From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.mypy-boto3-dlm: 1.44.16 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:34 +0000
Message-ID: <602713.patch.229aaedf18be@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/229aaedf18be068ad0196e044848721a1b4daae0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index de4ccb1828da..fdf874f9ef57 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -407,8 +407,8 @@ in
       "sha256-ouTE8QkK2s3TAT3CNGSDtw93zXV7hKv9BB+CbZbRzcY=";
 
   mypy-boto3-dlm =
-    buildMypyBoto3Package "dlm" "1.44.16"
-      "sha256-AyDc0xk2NdwLVMrmIC/sXMBhzkwB6p8iwaGNjwQAolA=";
+    buildMypyBoto3Package "dlm" "1.45.0"
+      "sha256-XJF0flSP86iVLIzZSKxuYZXooRXLKPJaKCKaxRBKvDk=";
 
   mypy-boto3-dms =
     buildMypyBoto3Package "dms" "1.44.0"
