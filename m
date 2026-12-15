From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 005/100] python3Packages.mypy-boto3-codeguru-security: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:04 +0000
Message-ID: <602713.patch.0443c6bdf89f@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/0443c6bdf89f57a2a541b2a6d55946136a89a01d
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 26bc8513f837..80bcf9ab24a4 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -283,8 +283,8 @@ in
       "sha256-wbof9qpyQfC5Zbk75P8igpuMpld+yURYEG+qcXfSJR4=";
 
   mypy-boto3-codeguru-security =
-    buildMypyBoto3Package "codeguru-security" "1.44.0"
-      "sha256-rVA1GaK4UtJ61s8uHlnVAXv3SehkFHqJOBHA0CC/VXY=";
+    buildMypyBoto3Package "codeguru-security" "1.45.0"
+      "sha256-w1IQz4XqljhkrmXdVB8suLju0GnN3ggTgw+IonS1r/Y=";
 
   mypy-boto3-codeguruprofiler =
     buildMypyBoto3Package "codeguruprofiler" "1.44.0"
