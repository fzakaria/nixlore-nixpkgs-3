From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 062/100] python3Packages.mypy-boto3-fis: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:10:01 +0000
Message-ID: <602713.patch.9d1fec8545df@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/9d1fec8545dfb7be4a53016218dea34acc7b9749
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 0c02701a9c35..2aa486948517 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -535,8 +535,8 @@ in
       "sha256-HBtbYK+EZm4rq9j6MPwW6R7G3stBgaXoFffyrp8mi/Y=";
 
   mypy-boto3-fis =
-    buildMypyBoto3Package "fis" "1.44.0"
-      "sha256-6vRlZkMB25BqngXqmYzhMUE9a7iX9SpxNv5deb1fZUo=";
+    buildMypyBoto3Package "fis" "1.45.0"
+      "sha256-HH8F16UX/dgaX0ZPbcJfeoyR6k+gPF2FUseE8FsC2Mg=";
 
   mypy-boto3-fms =
     buildMypyBoto3Package "fms" "1.44.0"
