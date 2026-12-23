From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.mypy-boto3-kms: 1.45.0 -> 1.45.7
Date: Wed, 23 Dec 2026 20:17:26 +0000
Message-ID: <606609.patch.2ad23cb71336@nixpkgs.nixlore.dev>
In-Reply-To: <606609@nixpkgs.nixlore.dev>
References: <606609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606609/commits/2ad23cb71336ae6c7568d67ea7d60375305add74
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9111e1492cf1..ad16450276c1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -758,8 +758,8 @@ in
       "sha256-FJZGihHoPbjXFDfTvjNFqqJUA7i9TOUdbN9oc6Bx4FM=";
 
   mypy-boto3-kms =
-    buildMypyBoto3Package "kms" "1.45.0"
-      "sha256-iFrBkzolJgTISg52vvzgItUAXESV1Zi75af6LiVLkDU=";
+    buildMypyBoto3Package "kms" "1.45.7"
+      "sha256-QpOhF2SEbLnJQg6hunVKyTHpoNAqLAb7B/rGaHpIJXU=";
 
   mypy-boto3-lakeformation =
     buildMypyBoto3Package "lakeformation" "1.45.0"
