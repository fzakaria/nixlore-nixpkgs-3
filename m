From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/9] python3Packages.mypy-boto3-connect: 1.45.7 -> 1.45.9
Date: Wed, 30 Dec 2026 08:51:21 +0000
Message-ID: <609342.patch.32ca93b9dbc2@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/32ca93b9dbc2852269f8300262dd8673f02a291f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1c6258c0fda4..12a604f1bf0d 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -335,8 +335,8 @@ in
       "sha256-eKsDX1i1XT+zLZwOAgFFTGUdiaKCRDHnvb4IlSRCs78=";
 
   mypy-boto3-connect =
-    buildMypyBoto3Package "connect" "1.45.7"
-      "sha256-4io47WzM7L3KNN/pVpz1S8WW/R6TCM9LKdF2QasJC0I=";
+    buildMypyBoto3Package "connect" "1.45.9"
+      "sha256-aqL94Lo9U5lv//OWwA5jD6m6lZa779OcsbmdI6FXOaM=";
 
   mypy-boto3-connect-contact-lens =
     buildMypyBoto3Package "connect-contact-lens" "1.45.0"
