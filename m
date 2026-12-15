From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 097/100] python3Packages.mypy-boto3-ivs-realtime: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:36 +0000
Message-ID: <602713.patch.6f82c096c714@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/6f82c096c71491a085631d8f00a6504c09ba7d77
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a7b282c9b466..c91854af1d92 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -698,8 +698,8 @@ in
       "sha256-O9kchLn+J2vcU1DE0LACUi953PtTHR1j5vJuQqeZ2pY=";
 
   mypy-boto3-ivs-realtime =
-    buildMypyBoto3Package "ivs-realtime" "1.44.0"
-      "sha256-yfd/Mmp1bfz4jkKkPinEYdYb+04yYdpOWyJhC6uIgFA=";
+    buildMypyBoto3Package "ivs-realtime" "1.45.0"
+      "sha256-yzdoc6U20eHhu5yeX4DxmgwgqrQwEKH9q+nhJgqjzGE=";
 
   mypy-boto3-ivschat =
     buildMypyBoto3Package "ivschat" "1.44.0"
