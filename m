From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.mypy-boto3-dax: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:28 +0000
Message-ID: <602713.patch.4cd4e35e3dc8@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/4cd4e35e3dc8584f87d518ba8170c6c32b654f56
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 3ab5bd39043e..dcc682457594 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -383,8 +383,8 @@ in
       "sha256-Ej/kzHKu3Z3SjFax7YN5fMvYWhjU45LU0DyeeuAI4Js=";
 
   mypy-boto3-dax =
-    buildMypyBoto3Package "dax" "1.44.0"
-      "sha256-zr47k2YV3WHv4LBF0OwQIIuHvg8PDyek3say/IElQ7w=";
+    buildMypyBoto3Package "dax" "1.45.0"
+      "sha256-R3QhK6uy3quPIFSy+vOOAyrRCrECh9Z/O7Me/rDvKPM=";
 
   mypy-boto3-detective =
     buildMypyBoto3Package "detective" "1.44.0"
