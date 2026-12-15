From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 064/100] python3Packages.mypy-boto3-forecast: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:03 +0000
Message-ID: <602713.patch.c93c0bfae8b8@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/c93c0bfae8b80cd3902e5042280e717befb6e325
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bd55e15bd799..bbade6e94f3b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -543,8 +543,8 @@ in
       "sha256-mdyyjrW+xjwldHDObtNOPfZ94WOKnFxtdrKE2YE29ak=";
 
   mypy-boto3-forecast =
-    buildMypyBoto3Package "forecast" "1.44.0"
-      "sha256-qnBIjfKjwKIJuZq9RlEK2BA1iDtHyMSIwklsxIHIDlo=";
+    buildMypyBoto3Package "forecast" "1.45.0"
+      "sha256-rTBVaSlNB84EdniBhvK0Kri9z31E+vF9a1WxeFNZJpg=";
 
   mypy-boto3-forecastquery =
     buildMypyBoto3Package "forecastquery" "1.44.0"
