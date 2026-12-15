From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.mypy-boto3-directconnect: 1.44.1 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:32 +0000
Message-ID: <602713.patch.8a46bbb1c0f1@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/8a46bbb1c0f13fdb0d9eacc5c897435380612a41
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b70b45da9ebd..562e099c1254 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -399,8 +399,8 @@ in
       "sha256-le6KYFRkJuM4CBemHaoUkQ7116ffTvKNz9v9nQijfA4=";
 
   mypy-boto3-directconnect =
-    buildMypyBoto3Package "directconnect" "1.44.1"
-      "sha256-G8oA8dku1ktSPVBW88+wl8Ge+SChBeJRbTiLM9JLH0k=";
+    buildMypyBoto3Package "directconnect" "1.45.0"
+      "sha256-Ultf1qkrxPRS9dI8vf6dkKo9Bq0e13gdd0VE8ievSlU=";
 
   mypy-boto3-discovery =
     buildMypyBoto3Package "discovery" "1.44.0"
