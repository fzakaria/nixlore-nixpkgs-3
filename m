From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 055/100] python3Packages.mypy-boto3-emr: 1.44.14 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:54 +0000
Message-ID: <602713.patch.492485de1c07@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/492485de1c07e271162e583ba147f7cca20dbb98
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index f0780d404525..7bdc09074ce5 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -495,8 +495,8 @@ in
       "sha256-lBfUzpYdvwyzQCsqCvqE7f1zDBNMRAFBvOPVKh+1Vcg=";
 
   mypy-boto3-emr =
-    buildMypyBoto3Package "emr" "1.44.14"
-      "sha256-NQ2yjKCKHjnRZAkMg57+s4TKkHl34Wq2hoZ4smERqNs=";
+    buildMypyBoto3Package "emr" "1.45.0"
+      "sha256-WAsfn7GLGar+0SKqTj61lQWuazdfUCEbEE0j6Tq2W2c=";
 
   mypy-boto3-emr-containers =
     buildMypyBoto3Package "emr-containers" "1.44.14"
