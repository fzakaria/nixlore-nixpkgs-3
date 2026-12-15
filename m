From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 059/100] python3Packages.mypy-boto3-es: 1.44.13 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:58 +0000
Message-ID: <602713.patch.6b76859584f4@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/6b76859584f4781b51963fb37c8b0ee56a798d20
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 318e1f03f847..e22a6b27a862 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -511,8 +511,8 @@ in
       "sha256-EjGv8g1OVc2/rUs6r1waxTi4lAXtqTBA0YKoB+zU4i0=";
 
   mypy-boto3-es =
-    buildMypyBoto3Package "es" "1.44.13"
-      "sha256-W3SIA/S5ktIN7vVXnhf4sY2ng8+HTyTWPgFQPCH+460=";
+    buildMypyBoto3Package "es" "1.45.0"
+      "sha256-Lc3pclJw/NqXioOlV8B2pdMKZRsWobCU9GcoHI04scw=";
 
   mypy-boto3-events =
     buildMypyBoto3Package "events" "1.44.0"
