From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 048/100] python3Packages.mypy-boto3-ecs: 1.44.4 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:47 +0000
Message-ID: <602713.patch.cdbfa75b240d@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/cdbfa75b240d1e51b8208e10070c65d7a5c5a932
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 6a9e318a5cb9..fed6ece6cc55 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -459,8 +459,8 @@ in
       "sha256-X5/ZH0z3WYqw1BWIp9+Uuvx98+yaIOTvMhf4ZDH68/s=";
 
   mypy-boto3-ecs =
-    buildMypyBoto3Package "ecs" "1.44.4"
-      "sha256-4Woiku3kxnC6lS1WiPa1GEGj833ltO+S44kXG1/vbfk=";
+    buildMypyBoto3Package "ecs" "1.45.0"
+      "sha256-tzMaCyi3ImWLYYw404ogUd/Dw0TFmS9u3XSED/7LAh4=";
 
   mypy-boto3-efs =
     buildMypyBoto3Package "efs" "1.44.19"
