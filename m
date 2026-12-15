From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 070/100] python3Packages.mypy-boto3-globalaccelerator: 1.44.11 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:09 +0000
Message-ID: <602713.patch.f96e527862df@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/f96e527862df2c4d66f2caf86d7de59844518eb8
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 166d3b9c4458..58998620f5cb 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -567,8 +567,8 @@ in
       "sha256-QEVzwpXQ4nm4aFN3mAkrGrSh0CbJKEELcbLmd7a/JtY=";
 
   mypy-boto3-globalaccelerator =
-    buildMypyBoto3Package "globalaccelerator" "1.44.11"
-      "sha256-yufiM9kC85y57Ourp8P+1YZAgxeTOaClyaP++09xfVM=";
+    buildMypyBoto3Package "globalaccelerator" "1.45.0"
+      "sha256-fpmmMEqkkkKEYAimBqPo0MoW9LeMQVMl1ZCFyNy3iOg=";
 
   mypy-boto3-glue =
     buildMypyBoto3Package "glue" "1.44.14"
