From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 091/100] python3Packages.mypy-boto3-polly: 1.45.0 -> 1.45.4
Date: Mon, 21 Dec 2026 21:35:13 +0000
Message-ID: <605724.patch.b9f5cf507192@nixpkgs.nixlore.dev>
In-Reply-To: <605724@nixpkgs.nixlore.dev>
References: <605724@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/605724/commits/b9f5cf5071927f70f4dfcf2f4ad932a2203f28f3
X-GitHub-Login: lorenzleutgeb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index ee62da4f52f4..e2c4af614f06 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1046,8 +1046,8 @@ in
       "sha256-+QmR87O7TBPP5WMtwcnUFRAczsk7Q4XCKLIXQ4FcWx4=";
 
   mypy-boto3-polly =
-    buildMypyBoto3Package "polly" "1.45.0"
-      "sha256-EePvpKeM3CmiPM789jhKucn8IKgWRtfbY9mXSJHSBzg=";
+    buildMypyBoto3Package "polly" "1.45.4"
+      "sha256-9lFoQJi83fPTJhD4S2WL+KlS69Mq+NA3xS+qVXoE4PM=";
 
   mypy-boto3-pricing =
     buildMypyBoto3Package "pricing" "1.45.0"
