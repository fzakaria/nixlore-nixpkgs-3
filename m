From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 022/100] python3Packages.mypy-boto3-controltower: 1.44.5 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:21 +0000
Message-ID: <602713.patch.14abe84e8498@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/14abe84e849893914ea5376785a1f5f3984e4ddf
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5fa9b0369965..4e6340a99cb1 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -355,8 +355,8 @@ in
       "sha256-AAEYp7ewEPV7ITuXfIcKcZ72V/5QNiCwZsfovAPQPho=";
 
   mypy-boto3-controltower =
-    buildMypyBoto3Package "controltower" "1.44.5"
-      "sha256-UwOb9jlZVg0+ARKlexB8U8P3lR42x0Go9U7NCZ0mfTM=";
+    buildMypyBoto3Package "controltower" "1.45.0"
+      "sha256-3khOijJyGBVjtKlrQRor9NOzT5x6pRuPJ8aPKyeP38s=";
 
   mypy-boto3-cur =
     buildMypyBoto3Package "cur" "1.44.0"
