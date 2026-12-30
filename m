From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/9] python3Packages.mypy-boto3-mediaconvert: 1.45.0 -> 1.45.9
Date: Wed, 30 Dec 2026 08:51:22 +0000
Message-ID: <609342.patch.4dafd75211c4@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/4dafd75211c4981abc9359103394b40f09d9f3c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 12a604f1bf0d..f4326ab36560 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -858,8 +858,8 @@ in
       "sha256-W8ewyxZ7/f/LT0vahEpgJHXfi1JZwkKf+W066bYpcPY=";
 
   mypy-boto3-mediaconvert =
-    buildMypyBoto3Package "mediaconvert" "1.45.0"
-      "sha256-mYwsq6a/NkdyjpI3ZO5uvVTnceHpBJAbu8nZCbDjHiY=";
+    buildMypyBoto3Package "mediaconvert" "1.45.9"
+      "sha256-aD52YLsWMGoHv+FynTvaEcgzSfby92f0eAjricKs29U=";
 
   mypy-boto3-medialive =
     buildMypyBoto3Package "medialive" "1.45.8"
