From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.mypy-boto3-gamelift: 1.45.0 -> 1.45.3
Date: Sat, 19 Dec 2026 09:39:27 +0000
Message-ID: <604580.patch.e342e2a7741b@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/e342e2a7741b73c4adad64aff9beadc44a240545
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e8dd3c06d171..b4bdab6bf29f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -559,8 +559,8 @@ in
       "sha256-/wJF7u8KwwgBt48LHqGZdl/JdTqS0ZMRruRrnrpx+Ww=";
 
   mypy-boto3-gamelift =
-    buildMypyBoto3Package "gamelift" "1.45.0"
-      "sha256-Y60dGd6TWXjW+Ce4gDtqgI7lL1prVMp6ZxzcC6xZBX0=";
+    buildMypyBoto3Package "gamelift" "1.45.3"
+      "sha256-ANRbSNQBpmfSLtItH0+epmBOEYfr6XPFGCOTBl+ojUU=";
 
   mypy-boto3-glacier =
     buildMypyBoto3Package "glacier" "1.45.0"
