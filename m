From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 047/100] python3Packages.mypy-boto3-ecr-public: 1.44.15 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:46 +0000
Message-ID: <602713.patch.69a5d87cd3f2@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/69a5d87cd3f2f4d324e172c59825f4ace60a4f0e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 587fb30aa339..6a9e318a5cb9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -455,8 +455,8 @@ in
       "sha256-3RGwLs/BFdQUzTg3jZL5uJUrmnszk8b7FVzT6DJAZ1c=";
 
   mypy-boto3-ecr-public =
-    buildMypyBoto3Package "ecr-public" "1.44.15"
-      "sha256-W0i42zuDka5z6prwOta+Mq85XzA9sNsFOIjEw7XveFA=";
+    buildMypyBoto3Package "ecr-public" "1.45.0"
+      "sha256-X5/ZH0z3WYqw1BWIp9+Uuvx98+yaIOTvMhf4ZDH68/s=";
 
   mypy-boto3-ecs =
     buildMypyBoto3Package "ecs" "1.44.4"
