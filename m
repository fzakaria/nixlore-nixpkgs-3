From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 092/100] python3Packages.mypy-boto3-iotsitewise: 1.44.22 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:31 +0000
Message-ID: <602713.patch.818467291683@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/818467291683131339fb164cda2766dd2ad20e00
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b60a47ffca33..307461c4f607 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -678,8 +678,8 @@ in
       "sha256-iPBxOoFGzN9mxYnFzRoZkB1j1hYCnu89ne+Q8nNAJvE=";
 
   mypy-boto3-iotsitewise =
-    buildMypyBoto3Package "iotsitewise" "1.44.22"
-      "sha256-SCEt18aGUqw3MyuvuEqHn1SDIQPRmU+Pn2rVspVjMro=";
+    buildMypyBoto3Package "iotsitewise" "1.45.0"
+      "sha256-1BQR/r/VpqpKbkxy5nmhhHINPd4YcrpT0Y5MAUSMph4=";
 
   mypy-boto3-iotthingsgraph =
     buildMypyBoto3Package "iotthingsgraph" "1.44.0"
