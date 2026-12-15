From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 090/100] python3Packages.mypy-boto3-iotfleetwise: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:29 +0000
Message-ID: <602713.patch.439f25782b2a@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/439f25782b2a293cd78f5c69116d9472cc2f720e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b5eb203da565..f63a4cfdabb9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -670,8 +670,8 @@ in
       "sha256-SeJi6Z/TJAiqL6+21CMP6iZF/Skv1hnmldPrJpOHUfo=";
 
   mypy-boto3-iotfleetwise =
-    buildMypyBoto3Package "iotfleetwise" "1.44.0"
-      "sha256-PAuElrrnr4Lw/lP4BPwbHlEbJ2vbiys82wpzo/FskSU=";
+    buildMypyBoto3Package "iotfleetwise" "1.45.0"
+      "sha256-W+mb9ipnUo1g8DKSLIpyPUreocVSZmFOKAL6Jadh/s8=";
 
   mypy-boto3-iotsecuretunneling =
     buildMypyBoto3Package "iotsecuretunneling" "1.44.0"
