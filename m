From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 037/100] python3Packages.mypy-boto3-docdb: 1.44.3 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:36 +0000
Message-ID: <602713.patch.d4125ba50860@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/d4125ba5086019735b9364cd410f5eaaff205c92
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 366743bd6ea7..edc3c4795dc6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -415,8 +415,8 @@ in
       "sha256-/z+8cdNG8A6Hlu0wnbo94Qk0VYyzuTSWhOzD2phcoUI=";
 
   mypy-boto3-docdb =
-    buildMypyBoto3Package "docdb" "1.44.3"
-      "sha256-fLsW25aUKKQWLWpQJi8nuDIBZuX6eWL2N6OAzueej7s=";
+    buildMypyBoto3Package "docdb" "1.45.0"
+      "sha256-r9fBRmRqSgQ4+h5zFX8gNPDQ+rthN9KUntasEpwtFjE=";
 
   mypy-boto3-docdb-elastic =
     buildMypyBoto3Package "docdb-elastic" "1.44.0"
