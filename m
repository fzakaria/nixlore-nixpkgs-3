From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.mypy-boto3-iotsecuretunneling: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:30 +0000
Message-ID: <602713.patch.325ffb7808f5@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/325ffb7808f5b3b1d5d2358c2d53e917a827aee3
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f63a4cfdabb9..b60a47ffca33 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -674,8 +674,8 @@ in
       "sha256-W+mb9ipnUo1g8DKSLIpyPUreocVSZmFOKAL6Jadh/s8=";
 
   mypy-boto3-iotsecuretunneling =
-    buildMypyBoto3Package "iotsecuretunneling" "1.44.0"
-      "sha256-uK54/ED/f+CGQkBSAlesSVsPHfKjTjmYtVSF1eEK4lU=";
+    buildMypyBoto3Package "iotsecuretunneling" "1.45.0"
+      "sha256-iPBxOoFGzN9mxYnFzRoZkB1j1hYCnu89ne+Q8nNAJvE=";
 
   mypy-boto3-iotsitewise =
     buildMypyBoto3Package "iotsitewise" "1.44.22"
