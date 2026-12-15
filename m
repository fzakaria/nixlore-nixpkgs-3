From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 080/100] python3Packages.mypy-boto3-identitystore: 1.44.1 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:19 +0000
Message-ID: <602713.patch.a788484fc875@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a788484fc875d0f1987afb0aca8df66872664e8a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 511848b0637a..378fd46f9676 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -606,8 +606,8 @@ in
       "sha256-KZmN35HqpSCG2mFGaLTfkXS6uUuw0op4SDV7drOLQxA=";
 
   mypy-boto3-identitystore =
-    buildMypyBoto3Package "identitystore" "1.44.1"
-      "sha256-V04tlhTPIUtEGXMq6DRsO7Vwj4mUhS3hqFl2LWwDPZY=";
+    buildMypyBoto3Package "identitystore" "1.45.0"
+      "sha256-+5bPKnl+E84jws4bncUtz0/gHDFr2oyQim9oPRer9I8=";
 
   mypy-boto3-imagebuilder =
     buildMypyBoto3Package "imagebuilder" "1.44.3"
