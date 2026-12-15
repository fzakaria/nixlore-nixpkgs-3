From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 069/100] python3Packages.mypy-boto3-glacier: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:08 +0000
Message-ID: <602713.patch.32b26bea3071@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/32b26bea3071e78ba4ac3d023c28ca488611d7cc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1d22a22ef158..166d3b9c4458 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -563,8 +563,8 @@ in
       "sha256-Y60dGd6TWXjW+Ce4gDtqgI7lL1prVMp6ZxzcC6xZBX0=";
 
   mypy-boto3-glacier =
-    buildMypyBoto3Package "glacier" "1.44.0"
-      "sha256-8YNelgWU/dkdSDQDKO/XfruiC2zFlb4CZjcfn/SFk7c=";
+    buildMypyBoto3Package "glacier" "1.45.0"
+      "sha256-QEVzwpXQ4nm4aFN3mAkrGrSh0CbJKEELcbLmd7a/JtY=";
 
   mypy-boto3-globalaccelerator =
     buildMypyBoto3Package "globalaccelerator" "1.44.11"
