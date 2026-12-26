From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/7] python3Packages.mypy-boto3-mediatailor: 1.45.0 -> 1.45.8
Date: Sat, 26 Dec 2026 10:41:50 +0000
Message-ID: <607595.patch.e173fcbc52aa@nixpkgs.nixlore.dev>
In-Reply-To: <607595@nixpkgs.nixlore.dev>
References: <607595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607595/commits/e173fcbc52aa3aaee5bfda6b818aaca583c7b1b9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 45e5522c7338..56e4f2a86d51 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -886,8 +886,8 @@ in
       "sha256-y7DzEcTMhKxDBmueYObfcsqagvul2iXQM2Uwj3z4ibg=";
 
   mypy-boto3-mediatailor =
-    buildMypyBoto3Package "mediatailor" "1.45.0"
-      "sha256-kedEWS/7Dytq05C5Af99pP8k0Anxatn3l5Jd3QEwXzM=";
+    buildMypyBoto3Package "mediatailor" "1.45.8"
+      "sha256-ALux8sSIpzLkK8jBTjklvU2f/fQoJ6OaLCStAZMLiKQ=";
 
   mypy-boto3-medical-imaging =
     buildMypyBoto3Package "medical-imaging" "1.45.0"
