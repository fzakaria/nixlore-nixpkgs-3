From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 045/100] python3Packages.mypy-boto3-ec2-instance-connect: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:44 +0000
Message-ID: <602713.patch.41ff27892ca9@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/41ff27892ca9dd0e47e3f8f0fbd282e789acdb04
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 1b175131baeb..035bbac0628a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -447,8 +447,8 @@ in
       "sha256-CZ8bgiUSZTYrWpjmFyCMDbxy+RCIS/1KQNXFvOqKYME=";
 
   mypy-boto3-ec2-instance-connect =
-    buildMypyBoto3Package "ec2-instance-connect" "1.44.0"
-      "sha256-eC0hbSSUD70LUsUPkTuVdxD7m5dYFfcNVC59sFk5rsg=";
+    buildMypyBoto3Package "ec2-instance-connect" "1.45.0"
+      "sha256-ZIeim8fRqyz59iydvNhrbpWI/GjU5pVjacc31hea7OQ=";
 
   mypy-boto3-ecr =
     buildMypyBoto3Package "ecr" "1.44.15"
