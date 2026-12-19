From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 032/100] python3Packages.mypy-boto3-rds: 1.45.0 -> 1.45.1
Date: Sat, 19 Dec 2026 09:39:35 +0000
Message-ID: <604580.patch.bb3fb0967bd2@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/bb3fb0967bd2a6bd27d3e9dc55ebe42d63e9edd7
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7ef65cac5a66..fe3bb6c61d3e 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1082,8 +1082,8 @@ in
       "sha256-catZm2QjWOJpt8cGmM/9GoigGk7uBrV4xi7bHjB7/TU=";
 
   mypy-boto3-rds =
-    buildMypyBoto3Package "rds" "1.45.0"
-      "sha256-bHXgW6qTmlaQT5Fgwmj0+rmn/7O2T/0DcQYVoh59lyY=";
+    buildMypyBoto3Package "rds" "1.45.1"
+      "sha256-M/3BTRU+xIpC9fMBXgJ9ECbqC4VDfAkvK/v16PVz7DQ=";
 
   mypy-boto3-rds-data =
     buildMypyBoto3Package "rds-data" "1.45.0"
