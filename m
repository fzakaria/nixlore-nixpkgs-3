From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 050/100] python3Packages.mypy-boto3-eks: 1.44.22 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:49 +0000
Message-ID: <602713.patch.5c8ddf5df923@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/5c8ddf5df923eb0b07ee26a63a15ff7a1bcdee45
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9a1c43812b9b..769460a53a9c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -467,8 +467,8 @@ in
       "sha256-GvpnIL61GASTklKTFqlUsmBWCcZulLDiopb6VldC2Ck=";
 
   mypy-boto3-eks =
-    buildMypyBoto3Package "eks" "1.44.22"
-      "sha256-D9li2MyTd1t3rLxFi+mlE98TBad2V/J+I597DSo84so=";
+    buildMypyBoto3Package "eks" "1.45.0"
+      "sha256-9s1NzeMWTvqB8Oxhj9UkJFv8F14SsvUQQizfLu6FETU=";
 
   mypy-boto3-elastic-inference =
     buildMypyBoto3Package "elastic-inference" "1.36.0"
