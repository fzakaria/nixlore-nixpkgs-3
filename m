From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 009/100] python3Packages.mypy-boto3-codestar-notifications: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:08 +0000
Message-ID: <602713.patch.2dd716f31228@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/2dd716f312285732c406c007e61e252b0b783895
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2e899e85f9ca..7904a46892fb 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -303,8 +303,8 @@ in
       "sha256-ZcBHFygPmpkeFaBKuetDPLXstS6feJMD5cKJmJPGggQ=";
 
   mypy-boto3-codestar-notifications =
-    buildMypyBoto3Package "codestar-notifications" "1.44.0"
-      "sha256-GSGfbFRXSOk80EN7nw3MK3wgZDboJdvZBqjgYDrzHVg=";
+    buildMypyBoto3Package "codestar-notifications" "1.45.0"
+      "sha256-BPOhejuUBfGDMQJbQK0Il3CddMzn2VFvx4NwJ/F4lSk=";
 
   mypy-boto3-cognito-identity =
     buildMypyBoto3Package "cognito-identity" "1.44.0"
