From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 035/100] python3Packages.mypy-boto3-securityhub: 1.45.0 -> 1.45.1
Date: Sat, 19 Dec 2026 09:39:38 +0000
Message-ID: <604580.patch.0a5428313fb0@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/0a5428313fb08ed205b4095ba1933dd438cab7e1
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c9fdf01324bf..f7c76aa4c071 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1218,8 +1218,8 @@ in
       "sha256-WwVyXmqgvhEHNGhevqaDsNlr94B0RjKBWnfTCu8AY/I=";
 
   mypy-boto3-securityhub =
-    buildMypyBoto3Package "securityhub" "1.45.0"
-      "sha256-Rletus8JurYzMMK+DD9fJ8gMyB1QNrfmyF3JCbUDM8U=";
+    buildMypyBoto3Package "securityhub" "1.45.1"
+      "sha256-8BhpMLMpH6hzAMaDY3cYptJjp/h/W1yUXdZZ+86x9P4=";
 
   mypy-boto3-securitylake =
     buildMypyBoto3Package "securitylake" "1.45.0"
