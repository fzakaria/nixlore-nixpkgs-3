From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 100/100] python3Packages.mypy-boto3-kafkaconnect: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:39 +0000
Message-ID: <602713.patch.a74cedca8afb@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a74cedca8afb71da6fe587104582ab2bdb4afbda
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4731ae2017e0..15d6a92829bb 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -710,8 +710,8 @@ in
       "sha256-AkpQOOkIOsEWZzJ0ZOp/QNJO0Rit6sESSvbeP8WEHvk=";
 
   mypy-boto3-kafkaconnect =
-    buildMypyBoto3Package "kafkaconnect" "1.44.0"
-      "sha256-q+Tnmh/V17hFstRU4hdifr+C7uklapCndCqkJhFiBOQ=";
+    buildMypyBoto3Package "kafkaconnect" "1.45.0"
+      "sha256-yJhZYRysaz9qZVmVFhS0K0euyYE6tcmsMIceuAsVjZc=";
 
   mypy-boto3-kendra =
     buildMypyBoto3Package "kendra" "1.44.0"
