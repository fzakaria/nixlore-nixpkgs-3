From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/5] python3Packages.mypy-boto3-account: 1.45.0 -> 1.45.7
Date: Wed, 23 Dec 2026 20:17:23 +0000
Message-ID: <606609.patch.7622e3478167@nixpkgs.nixlore.dev>
In-Reply-To: <606609@nixpkgs.nixlore.dev>
References: <606609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606609/commits/7622e347816769dc4a392b1fcdb3f841b83f2334
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index be42f57ebb04..b955160a0303 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -47,8 +47,8 @@ in
       "sha256-4EsTnbG6nWpV/DZkK/FTC3SPKoKJ0XIW/SlvyRD1iDo=";
 
   mypy-boto3-account =
-    buildMypyBoto3Package "account" "1.45.0"
-      "sha256-r8UbUjYlVhzmuPG7YutN2dpcvo+dUbYBlCrTf5RBEOA=";
+    buildMypyBoto3Package "account" "1.45.7"
+      "sha256-h9G68Gb5slyBPSnvZev4OyAr11WkyUfu1YFj7ospv8s=";
 
   mypy-boto3-acm =
     buildMypyBoto3Package "acm" "1.45.2"
