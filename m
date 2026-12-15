From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 016/100] python3Packages.mypy-boto3-config: 1.44.5 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:15 +0000
Message-ID: <602713.patch.a0baab94f815@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a0baab94f81550e68db994ba08f889470b9ea410
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a3964087b1e9..6ef6ce496f3d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -331,8 +331,8 @@ in
       "sha256-4ry0fas6x/TeGFL4pxetPCAjadzBENPcdGyqpCdvXSU=";
 
   mypy-boto3-config =
-    buildMypyBoto3Package "config" "1.44.5"
-      "sha256-/2LcLw4BMuZiq3tkMOhBYreupKRyPKW9p2clPd9cPL8=";
+    buildMypyBoto3Package "config" "1.45.0"
+      "sha256-eKsDX1i1XT+zLZwOAgFFTGUdiaKCRDHnvb4IlSRCs78=";
 
   mypy-boto3-connect =
     buildMypyBoto3Package "connect" "1.44.22"
