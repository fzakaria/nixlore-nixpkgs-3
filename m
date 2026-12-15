From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 027/100] python3Packages.mypy-boto3-datapipeline: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:26 +0000
Message-ID: <602713.patch.445b523c4bd9@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/445b523c4bd9d70c4267a03dee819cc95c051472
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 8977af09a731..e691ee84a00c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -375,8 +375,8 @@ in
       "sha256-OYPkr5cXY6sVXVqoFrnkp1ZQMN2+z952xxGRw24F7sg=";
 
   mypy-boto3-datapipeline =
-    buildMypyBoto3Package "datapipeline" "1.44.0"
-      "sha256-FDEjPH5F5uHLbEXYHd93tjJxI9IIARZgUPlL0gL/3gY=";
+    buildMypyBoto3Package "datapipeline" "1.45.0"
+      "sha256-GkFWzrqQmW9X9+HemLyuMproUX/imBpgXTnCsDkpA2w=";
 
   mypy-boto3-datasync =
     buildMypyBoto3Package "datasync" "1.44.1"
