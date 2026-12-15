From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 075/100] python3Packages.mypy-boto3-groundstation: 1.44.20 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:14 +0000
Message-ID: <602713.patch.72ec44caa80c@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/72ec44caa80c27aaeedcf96140859b409b2dbcfe
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ad9b9fb387b9..4e94fc30697a 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -586,8 +586,8 @@ in
       "sha256-GBPvkyIRCexDxw9ifrLiIMJVa5HsoEdS0IqPiaa9Jgo=";
 
   mypy-boto3-groundstation =
-    buildMypyBoto3Package "groundstation" "1.44.20"
-      "sha256-LDDeNLyITl/vrPEQcecZJl84VY2P0Frddn1Txd8DTFs=";
+    buildMypyBoto3Package "groundstation" "1.45.0"
+      "sha256-6XdkJPhip7LTACN5S4gAMQlXhHLJO7FNnHsF8K+gOjc=";
 
   mypy-boto3-guardduty =
     buildMypyBoto3Package "guardduty" "1.44.2"
