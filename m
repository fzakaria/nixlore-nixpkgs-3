From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 028/100] python3Packages.mypy-boto3-logs: 1.45.0 -> 1.45.3
Date: Sat, 19 Dec 2026 09:39:31 +0000
Message-ID: <604580.patch.e05ad5a1d3fc@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/e05ad5a1d3fcb99c96a56b78f591fff3bc46af67
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c99a2a7232e2..837fcd1ad41d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -806,8 +806,8 @@ in
       "sha256-mW2Ct+IIfiGT0r1PkydMHrrl2JOlG+OITrXq8mXvor4=";
 
   mypy-boto3-logs =
-    buildMypyBoto3Package "logs" "1.45.0"
-      "sha256-3jhQ7G8c7QU7hWBhr0AOe6osusJz8B39PQYVnKHJxDI=";
+    buildMypyBoto3Package "logs" "1.45.3"
+      "sha256-gF4IiZF6apFbg3RQmuIePmunhh1x1isBTrmKu9WKlS8=";
 
   mypy-boto3-lookoutequipment =
     buildMypyBoto3Package "lookoutequipment" "1.45.0"
