From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 093/100] python3Packages.mypy-boto3-iotthingsgraph: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:32 +0000
Message-ID: <602713.patch.6bc242813bc8@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/6bc242813bc81963943c4ee33b60c65280bca6c9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 307461c4f607..2050041cb4e7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -682,8 +682,8 @@ in
       "sha256-1BQR/r/VpqpKbkxy5nmhhHINPd4YcrpT0Y5MAUSMph4=";
 
   mypy-boto3-iotthingsgraph =
-    buildMypyBoto3Package "iotthingsgraph" "1.44.0"
-      "sha256-qk7Okb8ENeJwDAqg3aFoS8RrI8UNPmcqYAxhHZnxO00=";
+    buildMypyBoto3Package "iotthingsgraph" "1.45.0"
+      "sha256-P7+Jb+HZjjXlUNG/l/NcYVLD6d3UjB2cqaxKA6aSajo=";
 
   mypy-boto3-iottwinmaker =
     buildMypyBoto3Package "iottwinmaker" "1.44.0"
