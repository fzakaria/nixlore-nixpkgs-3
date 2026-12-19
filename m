From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 023/100] python3Packages.mypy-boto3-ecs: 1.45.0 -> 1.45.2
Date: Sat, 19 Dec 2026 09:39:26 +0000
Message-ID: <604580.patch.cb062663eb2c@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/cb062663eb2cf1673ad96830f243283a8799eafa
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7deff7d248cf..e8dd3c06d171 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -459,8 +459,8 @@ in
       "sha256-X5/ZH0z3WYqw1BWIp9+Uuvx98+yaIOTvMhf4ZDH68/s=";
 
   mypy-boto3-ecs =
-    buildMypyBoto3Package "ecs" "1.45.0"
-      "sha256-tzMaCyi3ImWLYYw404ogUd/Dw0TFmS9u3XSED/7LAh4=";
+    buildMypyBoto3Package "ecs" "1.45.2"
+      "sha256-i5o3tHJMdFt0upiShryUp9Ii+cy1qBqvlvYlW1VsYDs=";
 
   mypy-boto3-efs =
     buildMypyBoto3Package "efs" "1.45.0"
