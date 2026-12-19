From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 025/100] python3Packages.mypy-boto3-glue: 1.45.0 -> 1.45.1
Date: Sat, 19 Dec 2026 09:39:28 +0000
Message-ID: <604580.patch.c16a595ac168@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/c16a595ac1685f22619ce004dd82a8a1ef1e8638
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b4bdab6bf29f..e506ab02532f 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -571,8 +571,8 @@ in
       "sha256-fpmmMEqkkkKEYAimBqPo0MoW9LeMQVMl1ZCFyNy3iOg=";
 
   mypy-boto3-glue =
-    buildMypyBoto3Package "glue" "1.45.0"
-      "sha256-zYjbMTVaujPHxYO6pmKKCbR0Wc7Nn0UQdMx2rmjQ7Ao=";
+    buildMypyBoto3Package "glue" "1.45.1"
+      "sha256-bnoPWM8G5moG4XrLuUEKVygo7QMWxT8TiWhsdzjnQsc=";
   mypy-boto3-grafana =
     buildMypyBoto3Package "grafana" "1.45.0"
       "sha256-Jh2FF4jJ/ALKfGkHG1pK42g0DFak+4aD4Rk3FMIQsAs=";
