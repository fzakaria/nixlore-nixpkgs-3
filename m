From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/7] python3Packages.mypy-boto3-lightsail: 1.45.0 -> 1.45.8
Date: Sat, 26 Dec 2026 10:41:48 +0000
Message-ID: <607595.patch.2d6b084ff58e@nixpkgs.nixlore.dev>
In-Reply-To: <607595@nixpkgs.nixlore.dev>
References: <607595@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607595/commits/2d6b084ff58e0bb56bf6673f9155c849a8a814e3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fd4ff47ce4a4..aae086a1cd1a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -798,8 +798,8 @@ in
       "sha256-YXyV8GzdPxC7s9vg+LJiGOO8uQPUQxfVrFx1RRhAOfM=";
 
   mypy-boto3-lightsail =
-    buildMypyBoto3Package "lightsail" "1.45.0"
-      "sha256-kro6Ual/lwfBEgiCxup3HhJgVnRZM6ig5ExiwpgmnM4=";
+    buildMypyBoto3Package "lightsail" "1.45.8"
+      "sha256-ng0/nrQC0DQSmlNEYb/J3PkYyBY2A12Jv6IpZzRdLPU=";
 
   mypy-boto3-location =
     buildMypyBoto3Package "location" "1.45.0"
