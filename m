From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 063/100] python3Packages.mypy-boto3-fms: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:02 +0000
Message-ID: <602713.patch.7ce86868cc44@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/7ce86868cc448beec87370801a0de3bb571822dc
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2aa486948517..bd55e15bd799 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -539,8 +539,8 @@ in
       "sha256-HH8F16UX/dgaX0ZPbcJfeoyR6k+gPF2FUseE8FsC2Mg=";
 
   mypy-boto3-fms =
-    buildMypyBoto3Package "fms" "1.44.0"
-      "sha256-Lc421qeNx7oncCZ1rauYsOwqnHVLfooNdzu3hZm3xuI=";
+    buildMypyBoto3Package "fms" "1.45.0"
+      "sha256-mdyyjrW+xjwldHDObtNOPfZ94WOKnFxtdrKE2YE29ak=";
 
   mypy-boto3-forecast =
     buildMypyBoto3Package "forecast" "1.44.0"
