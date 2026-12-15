From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 024/100] python3Packages.mypy-boto3-customer-profiles: 1.44.19 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:23 +0000
Message-ID: <602713.patch.851efa278c64@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/851efa278c647070a29f5ef815d2399e11b5b00b
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 66fd85240706..73c27ccac204 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -363,8 +363,8 @@ in
       "sha256-9ufNz/nx41mV/cKrLjdcEX/6zE1KE9K3YzQcOJZ+eU4=";
 
   mypy-boto3-customer-profiles =
-    buildMypyBoto3Package "customer-profiles" "1.44.19"
-      "sha256-/AZI6xkJoiE/XkhTkA575AlHuVUl1nZRKh85Zc9vhsA=";
+    buildMypyBoto3Package "customer-profiles" "1.45.0"
+      "sha256-3Q83s4QhzI0XEQmIatumqbItUFO5+N2crH4rFK64HuA=";
 
   mypy-boto3-databrew =
     buildMypyBoto3Package "databrew" "1.44.0"
