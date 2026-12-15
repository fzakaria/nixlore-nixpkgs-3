From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 015/100] python3Packages.mypy-boto3-compute-optimizer: 1.44.16 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:14 +0000
Message-ID: <602713.patch.9640f95c517e@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/9640f95c517e200ce07ed15e08974ed9c7fb515a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 72c93593c147..a3964087b1e9 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -327,8 +327,8 @@ in
       "sha256-bItlMKM3K3k2TFVvbDcBDHZPyw+uxeAoqNjafTnp4M0=";
 
   mypy-boto3-compute-optimizer =
-    buildMypyBoto3Package "compute-optimizer" "1.44.16"
-      "sha256-ExBs+Hn6+6dgVO9uWjbZ2PPu4C8/dQFwkZan2GztVlY=";
+    buildMypyBoto3Package "compute-optimizer" "1.45.0"
+      "sha256-4ry0fas6x/TeGFL4pxetPCAjadzBENPcdGyqpCdvXSU=";
 
   mypy-boto3-config =
     buildMypyBoto3Package "config" "1.44.5"
