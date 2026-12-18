From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 11/41] python3Packages.mypy-boto3-gamelift: 1.45.0 -> 1.45.3
Date: Fri, 18 Dec 2026 13:53:07 +0000
Message-ID: <604219.patch.e342e2a7741b@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/e342e2a7741b73c4adad64aff9beadc44a240545
X-GitHub-Login: fabaff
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
