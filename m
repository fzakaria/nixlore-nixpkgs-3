From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 34/41] python3Packages.mypy-boto3-wisdom: 1.44.0 -> 1.45.0
Date: Fri, 18 Dec 2026 13:53:30 +0000
Message-ID: <604219.patch.084cd37d49f2@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/084cd37d49f222ad4f7e946ba6d3a3b6cc4d3486
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index a5b2c3fb1caa..b44e7625ba78 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1402,8 +1402,8 @@ in
       "sha256-V6ETHrnBX6Xzg+h/BFGQ8KM0O1MJlRLcW//yI6R0p7U=";
 
   mypy-boto3-wisdom =
-    buildMypyBoto3Package "wisdom" "1.44.0"
-      "sha256-zMcjT8VrOMKDG2UWOdCKmzJ3sxyII9EsK6JG6eaiNQQ=";
+    buildMypyBoto3Package "wisdom" "1.45.0"
+      "sha256-PbRejhXAIKKhCQz1G/QG08JVfExb43dTQGWxmHPHZGM=";
 
   mypy-boto3-workdocs =
     buildMypyBoto3Package "workdocs" "1.44.0"
