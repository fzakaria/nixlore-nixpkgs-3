From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 031/100] python3Packages.mypy-boto3-devicefarm: 1.44.8 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:30 +0000
Message-ID: <602713.patch.5752bce34723@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/5752bce34723f673f298c4bdf68375405f67a878
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 358493d8cde6..ed9587252f65 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -391,8 +391,8 @@ in
       "sha256-QgosRZfpyQuy6t/y6mrGOp8giAJExBhKVBv0k+PvupY=";
 
   mypy-boto3-devicefarm =
-    buildMypyBoto3Package "devicefarm" "1.44.8"
-      "sha256-xzD2rXeuoeERjQSxlqlJ9P4CDQ2mDXd+ZFqLKW7uMUw=";
+    buildMypyBoto3Package "devicefarm" "1.45.0"
+      "sha256-0jxWZULMor2aPeuCJ9jr4QwUd/9hfvJ6fgnJWd7/FJc=";
 
   mypy-boto3-devops-guru =
     buildMypyBoto3Package "devops-guru" "1.44.0"
