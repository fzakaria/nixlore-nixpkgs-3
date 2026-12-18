From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 24/41] python3Packages.mypy-boto3-ssm-sap: 1.45.0 -> 1.45.1
Date: Fri, 18 Dec 2026 13:53:20 +0000
Message-ID: <604219.patch.371ca557f02b@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/371ca557f02b7c79fe8e83e0e7554848f35c8482
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 448e8798e1b2..ea871053cf2b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1302,8 +1302,8 @@ in
       "sha256-DcKyVralDn4q7YiQoqQgt3Y/QGf7daYltPdb7+xPME0=";
 
   mypy-boto3-ssm-sap =
-    buildMypyBoto3Package "ssm-sap" "1.45.0"
-      "sha256-iHaGAMo4OE0X0P4HqFn82XW4bYPWC/xpMm/Vd0GE4js=";
+    buildMypyBoto3Package "ssm-sap" "1.45.1"
+      "sha256-R8XywgJ4IJHdoYAV/u0xVyNI0LNSQ4Mv4Fwx2VudCGg=";
 
   mypy-boto3-sso =
     buildMypyBoto3Package "sso" "1.45.0"
