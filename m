From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 030/100] python3Packages.mypy-boto3-detective: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:29 +0000
Message-ID: <602713.patch.ffc220bb64ce@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/ffc220bb64ce4a65acda6d28396fe8064a856775
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index dcc682457594..358493d8cde6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -387,8 +387,8 @@ in
       "sha256-R3QhK6uy3quPIFSy+vOOAyrRCrECh9Z/O7Me/rDvKPM=";
 
   mypy-boto3-detective =
-    buildMypyBoto3Package "detective" "1.44.0"
-      "sha256-Yu4X4IMJylI7wfbbM7qf+fEqjASO4B7s4D2j8VQFtKk=";
+    buildMypyBoto3Package "detective" "1.45.0"
+      "sha256-QgosRZfpyQuy6t/y6mrGOp8giAJExBhKVBv0k+PvupY=";
 
   mypy-boto3-devicefarm =
     buildMypyBoto3Package "devicefarm" "1.44.8"
