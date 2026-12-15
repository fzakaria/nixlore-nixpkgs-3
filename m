From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 089/100] python3Packages.mypy-boto3-iotdeviceadvisor: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:28 +0000
Message-ID: <602713.patch.b92cf3d03b81@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/b92cf3d03b8188a97d2f97a0c72f20c0c55fd2a0
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 4945314df990..b5eb203da565 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -654,8 +654,8 @@ in
       "sha256-KnsQjmsXPq1VOsgdfPQ8NpXbXJ3ed3nQ6u4xd5SvGHI=";
 
   mypy-boto3-iotdeviceadvisor =
-    buildMypyBoto3Package "iotdeviceadvisor" "1.44.0"
-      "sha256-2vGcGCVVu8lDy0aTF2UPiv4DDOw6WyvWjha/evNFQ5M=";
+    buildMypyBoto3Package "iotdeviceadvisor" "1.45.0"
+      "sha256-iDmXUgxugucTz+xw3iY4pJBQ2HT4bjEq7Z+hebu/x8k=";
 
   mypy-boto3-iotevents =
     buildMypyBoto3Package "iotevents" "1.43.0"
