From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 054/100] python3Packages.mypy-boto3-elbv2: 1.44.23 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:53 +0000
Message-ID: <602713.patch.3e22840d9ace@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/3e22840d9acebaf65039d61875eb3e57675cdbf6
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fd62b8ebb5fe..f0780d404525 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -491,8 +491,8 @@ in
       "sha256-mdVmJm1yEgXqXYeK3Xputa7mISLBEcpBwmVPd7jp7To=";
 
   mypy-boto3-elbv2 =
-    buildMypyBoto3Package "elbv2" "1.44.23"
-      "sha256-ap8M4jItva0Tk/LYuy26YR7g1gUgq2EAN5ezJuN7egc=";
+    buildMypyBoto3Package "elbv2" "1.45.0"
+      "sha256-lBfUzpYdvwyzQCsqCvqE7f1zDBNMRAFBvOPVKh+1Vcg=";
 
   mypy-boto3-emr =
     buildMypyBoto3Package "emr" "1.44.14"
