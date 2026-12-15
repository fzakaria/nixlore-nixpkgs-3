From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 065/100] python3Packages.mypy-boto3-forecastquery: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:04 +0000
Message-ID: <602713.patch.07e529bdbb2c@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/07e529bdbb2c01a59713a8cf85a0c1fc77509ce9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bbade6e94f3b..e32c95bb94c8 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -547,8 +547,8 @@ in
       "sha256-rTBVaSlNB84EdniBhvK0Kri9z31E+vF9a1WxeFNZJpg=";
 
   mypy-boto3-forecastquery =
-    buildMypyBoto3Package "forecastquery" "1.44.0"
-      "sha256-jeJqwOiO3N3+0l89gwLY9gMN5MjS8oTv96y0FSgJddc=";
+    buildMypyBoto3Package "forecastquery" "1.45.0"
+      "sha256-kC4z0WVPuw+nLZXdH6r7GvwYKPFltw8WAV358MZYwec=";
 
   mypy-boto3-frauddetector =
     buildMypyBoto3Package "frauddetector" "1.44.0"
