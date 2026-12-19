From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 029/100] python3Packages.mypy-boto3-marketplace-catalog: 1.45.0 -> 1.45.1
Date: Sat, 19 Dec 2026 09:39:32 +0000
Message-ID: <604580.patch.163bb1d0b839@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/163bb1d0b839d8ae0eab60fdb8d06de376256493
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 837fcd1ad41d..4471f31968fd 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -842,8 +842,8 @@ in
       "sha256-IFGcJpVfPuBsFz5K1e/S5VD4zh8O87yX558M4S0LLis=";
 
   mypy-boto3-marketplace-catalog =
-    buildMypyBoto3Package "marketplace-catalog" "1.45.0"
-      "sha256-bYoRSf9kYgoA6P4SDuajuDCvolrW7UmfQ1jN5qYmW6k=";
+    buildMypyBoto3Package "marketplace-catalog" "1.45.1"
+      "sha256-brgdA615C9DeJEvREoKDMgnTT630iVU+GLvcl9w4ke4=";
 
   mypy-boto3-marketplace-entitlement =
     buildMypyBoto3Package "marketplace-entitlement" "1.45.0"
