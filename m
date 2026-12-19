From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.mypy-boto3-sesv2: 1.45.0 -> 1.45.2
Date: Sat, 19 Dec 2026 09:39:39 +0000
Message-ID: <604580.patch.e0153cf60863@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/e0153cf608630e739494ce909970b190f3f1d0ba
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f7c76aa4c071..448e8798e1b2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1250,8 +1250,8 @@ in
       "sha256-EHZ6YtNViQQsgMYXxiYV+c0zAs/7c/KwVniveqpmrQ4=";
 
   mypy-boto3-sesv2 =
-    buildMypyBoto3Package "sesv2" "1.45.0"
-      "sha256-kYSTtkWtl/xwfTmmuwsv8UyVfZIQKU0/6n33zUA1dGM=";
+    buildMypyBoto3Package "sesv2" "1.45.2"
+      "sha256-EQd4e/wHuNcQFOSPP9BLvEfJCkAT4RGRBAifaMHl9JM=";
 
   mypy-boto3-shield =
     buildMypyBoto3Package "shield" "1.45.0"
