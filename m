From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 008/100] python3Packages.mypy-boto3-codestar-connections: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:07 +0000
Message-ID: <602713.patch.a42250079dd1@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/a42250079dd15dd540f82e3076922bf2499bc0f9
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index bfb76aa75a73..2e899e85f9ca 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -299,8 +299,8 @@ in
       "sha256-B9Aq+hh9BOzCIYMkS21IZYb3tNCnKnV2OpSIo48aeJM=";
 
   mypy-boto3-codestar-connections =
-    buildMypyBoto3Package "codestar-connections" "1.44.0"
-      "sha256-pc0MAl9bfGPloIt28PuRjgNsPwIOy5fDYnFBOJ+yQrM=";
+    buildMypyBoto3Package "codestar-connections" "1.45.0"
+      "sha256-ZcBHFygPmpkeFaBKuetDPLXstS6feJMD5cKJmJPGggQ=";
 
   mypy-boto3-codestar-notifications =
     buildMypyBoto3Package "codestar-notifications" "1.44.0"
