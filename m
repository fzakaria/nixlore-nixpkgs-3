From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 35/41] python3Packages.mypy-boto3-workdocs: 1.44.0 -> 1.45.0
Date: Fri, 18 Dec 2026 13:53:31 +0000
Message-ID: <604219.patch.a8484917887a@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/a8484917887af8c8fa78db8cc82b75d60712ea79
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index b44e7625ba78..5ed34f8ff9fc 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1406,8 +1406,8 @@ in
       "sha256-PbRejhXAIKKhCQz1G/QG08JVfExb43dTQGWxmHPHZGM=";
 
   mypy-boto3-workdocs =
-    buildMypyBoto3Package "workdocs" "1.44.0"
-      "sha256-jj7T8diuSbo3R+HiZL4MGNaeMT4z/Y9rjo8MdaBXW1U=";
+    buildMypyBoto3Package "workdocs" "1.45.0"
+      "sha256-kkwl1CqrtjNt5lPp0VvuUXc2wue+15myvgRsHbqrHBM=";
 
   mypy-boto3-worklink =
     buildMypyBoto3Package "worklink" "1.35.0"
