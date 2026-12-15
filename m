From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 085/100] python3Packages.mypy-boto3-internetmonitor: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:24 +0000
Message-ID: <602713.patch.1faab82e881e@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/1faab82e881e7a0e189d4c295662510df88fd01f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index dce54b81ff03..9f9e4d17a7aa 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -626,8 +626,8 @@ in
       "sha256-DpNeLfT2qJ3bQjqdhDBMjmlB/3I9AsfbHrcJo/nFiAI=";
 
   mypy-boto3-internetmonitor =
-    buildMypyBoto3Package "internetmonitor" "1.44.0"
-      "sha256-dZdl4fR5wOAfsF66ckTid2OAYci9PtgLIhVwUKESK14=";
+    buildMypyBoto3Package "internetmonitor" "1.45.0"
+      "sha256-gAEw3XbG+E2R0g63qe5kS5at9Nwro5Ujzix+FdTtS3E=";
 
   mypy-boto3-iot =
     buildMypyBoto3Package "iot" "1.44.0"
