From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 086/100] python3Packages.mypy-boto3-iot: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:25 +0000
Message-ID: <602713.patch.bc28e296a908@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/bc28e296a90889d3220abb87899730711af27a59
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 9f9e4d17a7aa..b1fb808df2f2 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -630,8 +630,8 @@ in
       "sha256-gAEw3XbG+E2R0g63qe5kS5at9Nwro5Ujzix+FdTtS3E=";
 
   mypy-boto3-iot =
-    buildMypyBoto3Package "iot" "1.44.0"
-      "sha256-aYobupi/fVHCqe40ukUzjTcut92Bp0L+FpmUEQvfBgo=";
+    buildMypyBoto3Package "iot" "1.45.0"
+      "sha256-T7u7uAEKnmn9dvA0itxZrSQ5I9Uf5MfgpbAjFPHCYFM=";
 
   mypy-boto3-iot-data =
     buildMypyBoto3Package "iot-data" "1.44.0"
