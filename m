From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 096/100] python3Packages.mypy-boto3-ivs: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:35 +0000
Message-ID: <602713.patch.0104bf6e756a@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/0104bf6e756a6edb55df92ca100c5afa75b7addb
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 22711b11ab75..a7b282c9b466 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -694,8 +694,8 @@ in
       "sha256-AzmtKdTTCKN4TFDSQ1G+8rmHDkLcujFHHmrYWGVHf7c=";
 
   mypy-boto3-ivs =
-    buildMypyBoto3Package "ivs" "1.44.0"
-      "sha256-QCz9pT5pRK/+J01m6z+1vIyOe/zpM4Ud9gxIjjkE6Ys=";
+    buildMypyBoto3Package "ivs" "1.45.0"
+      "sha256-O9kchLn+J2vcU1DE0LACUi953PtTHR1j5vJuQqeZ2pY=";
 
   mypy-boto3-ivs-realtime =
     buildMypyBoto3Package "ivs-realtime" "1.44.0"
