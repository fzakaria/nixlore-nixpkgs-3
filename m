From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 082/100] python3Packages.mypy-boto3-importexport: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:21 +0000
Message-ID: <602713.patch.11da29397046@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/11da29397046d7560151cdd4cd4c67f5c118b184
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 5200b84386d8..5ff5750a065c 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -614,8 +614,8 @@ in
       "sha256-N1SS5wFb/Yleo87aAkQCSKRgdHcO75Y9AbgVm7V0m4E=";
 
   mypy-boto3-importexport =
-    buildMypyBoto3Package "importexport" "1.44.0"
-      "sha256-jFU3LB2Fcc0KY4duOc+8hDTHYOtSYz+x2Pnaef9Unf0=";
+    buildMypyBoto3Package "importexport" "1.45.0"
+      "sha256-shA97rTwECtkOIjLyhGfyEPR47RRLm9Wr5XH3s2Ylno=";
 
   mypy-boto3-inspector =
     buildMypyBoto3Package "inspector" "1.44.0"
