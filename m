From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 046/100] python3Packages.mypy-boto3-wellarchitected: 1.44.4 -> 1.45.0
Date: Sat, 19 Dec 2026 09:39:49 +0000
Message-ID: <604580.patch.f7bc9b9d25f5@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/f7bc9b9d25f560d30efc7c4ae7e216fb9cdfa038
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 56c89f4632f3..a5b2c3fb1caa 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1398,8 +1398,8 @@ in
       "sha256-vsL12pwrG0A1T/tmBf/uySZiadnVY9T04/Yw7NQ7OV8=";
 
   mypy-boto3-wellarchitected =
-    buildMypyBoto3Package "wellarchitected" "1.44.4"
-      "sha256-l5ziwk/1qoT3CLsgbBAcbN514k2vsszCFf7kBQpf8jE=";
+    buildMypyBoto3Package "wellarchitected" "1.45.0"
+      "sha256-V6ETHrnBX6Xzg+h/BFGQ8KM0O1MJlRLcW//yI6R0p7U=";
 
   mypy-boto3-wisdom =
     buildMypyBoto3Package "wisdom" "1.44.0"
