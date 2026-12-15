From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 083/100] python3Packages.mypy-boto3-inspector: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:22 +0000
Message-ID: <602713.patch.4bc3f5b03555@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/4bc3f5b03555a190f5b0d51746cd1d6aaae452c2
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5ff5750a065c..46ca12160873 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -618,8 +618,8 @@ in
       "sha256-shA97rTwECtkOIjLyhGfyEPR47RRLm9Wr5XH3s2Ylno=";
 
   mypy-boto3-inspector =
-    buildMypyBoto3Package "inspector" "1.44.0"
-      "sha256-vb/GJXHTedWJecZWILJzAObi5GCpLRnSuu0MmQcx51o=";
+    buildMypyBoto3Package "inspector" "1.45.0"
+      "sha256-CBnEut38k4yE7mqfhgcRTmm/yD4/wTQ/+sim1Lga6MY=";
 
   mypy-boto3-inspector2 =
     buildMypyBoto3Package "inspector2" "1.44.23"
