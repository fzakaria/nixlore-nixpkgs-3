From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 039/100] python3Packages.mypy-boto3-drs: 1.44.16 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:38 +0000
Message-ID: <602713.patch.a74f6b75dee0@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a74f6b75dee0a6a964a3e8af50e12414fbaf2432
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index d7d210bbe8b6..8900421a5eec 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -423,8 +423,8 @@ in
       "sha256-sU46KfGJgw57UUoL8k8n0ge13aCLWuPfIzAAdk8parg=";
 
   mypy-boto3-drs =
-    buildMypyBoto3Package "drs" "1.44.16"
-      "sha256-3fsCR/VKlRei3CydUcSl5HVsCZZZGZ+xN+asrBlzMkM=";
+    buildMypyBoto3Package "drs" "1.45.0"
+      "sha256-yDo0j5m6ywUfT+vYcxfB03xGUcGwere3xlWzWlbiR3c=";
 
   mypy-boto3-ds =
     buildMypyBoto3Package "ds" "1.44.1"
