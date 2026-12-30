From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 3/9] python3Packages.mypy-boto3-medialive: 1.45.8 -> 1.45.9
Date: Wed, 30 Dec 2026 08:51:23 +0000
Message-ID: <609342.patch.5f2b4a46a489@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/5f2b4a46a48913bee04900f5ac6bf2dbb904176f
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f4326ab36560..799e02e09a61 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -862,8 +862,8 @@ in
       "sha256-aD52YLsWMGoHv+FynTvaEcgzSfby92f0eAjricKs29U=";
 
   mypy-boto3-medialive =
-    buildMypyBoto3Package "medialive" "1.45.8"
-      "sha256-TW22robMFeJqp3v2I+VEfOnW8DR+QDZiDuv/bFzFnhs=";
+    buildMypyBoto3Package "medialive" "1.45.9"
+      "sha256-x3uiy+y2Q0N7BMN3PzvUdPt/os6KfOggU0Wuq/tfVFg=";
 
   mypy-boto3-mediapackage =
     buildMypyBoto3Package "mediapackage" "1.45.0"
