From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 033/100] python3Packages.mypy-boto3-route53: 1.45.0 -> 1.45.2
Date: Sat, 19 Dec 2026 09:39:36 +0000
Message-ID: <604580.patch.fdeccdc8cef2@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/fdeccdc8cef26a01563e2028e6741f1dedb620e9
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fe3bb6c61d3e..d4601292d26b 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1130,8 +1130,8 @@ in
       "sha256-uDQrTA8+Fku5es5Wa2Xvs92sEqELq8XooRrEjw5jK9w=";
 
   mypy-boto3-route53 =
-    buildMypyBoto3Package "route53" "1.45.0"
-      "sha256-WajWOhKcEcfLzobYyXxTifCLP7Tfh2daxUal8OKgmZ0=";
+    buildMypyBoto3Package "route53" "1.45.2"
+      "sha256-LoZmWM22TMCNBSNlMKL3P/lfie3Uys0GNeubS5uwtxo=";
 
   mypy-boto3-route53-recovery-cluster =
     buildMypyBoto3Package "route53-recovery-cluster" "1.45.0"
