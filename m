From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 060/100] python3Packages.mypy-boto3-events: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:59 +0000
Message-ID: <602713.patch.27b800450677@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/27b80045067721c3d726528aa8c02bc1e7d9f4f0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index e22a6b27a862..000171e2a6ef 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -515,8 +515,8 @@ in
       "sha256-Lc3pclJw/NqXioOlV8B2pdMKZRsWobCU9GcoHI04scw=";
 
   mypy-boto3-events =
-    buildMypyBoto3Package "events" "1.44.0"
-      "sha256-nugl94CG6zVWyZ/wQVzlv3oj5ARjq7gCvyEhEnSnON4=";
+    buildMypyBoto3Package "events" "1.45.0"
+      "sha256-7FoJY4qTllQvii/b/f2NkbqRXghuNJ25NezGLQnitBo=";
 
   mypy-boto3-evidently =
     buildMypyBoto3Package "evidently" "1.42.35"
