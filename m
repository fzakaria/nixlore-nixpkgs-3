From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 084/100] python3Packages.mypy-boto3-inspector2: 1.44.23 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:23 +0000
Message-ID: <602713.patch.a7b972318cab@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a7b972318cab6ee3933cb1274a21814c9303aa5a
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 46ca12160873..dce54b81ff03 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -622,8 +622,8 @@ in
       "sha256-CBnEut38k4yE7mqfhgcRTmm/yD4/wTQ/+sim1Lga6MY=";
 
   mypy-boto3-inspector2 =
-    buildMypyBoto3Package "inspector2" "1.44.23"
-      "sha256-7LzXb6T/SM8ks0PAQU4bJ91t3rAjio6jVOB237+8xM0=";
+    buildMypyBoto3Package "inspector2" "1.45.0"
+      "sha256-DpNeLfT2qJ3bQjqdhDBMjmlB/3I9AsfbHrcJo/nFiAI=";
 
   mypy-boto3-internetmonitor =
     buildMypyBoto3Package "internetmonitor" "1.44.0"
