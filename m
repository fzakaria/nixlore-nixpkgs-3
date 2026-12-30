From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 5/9] python3Packages.mypy-boto3-workspaces: 1.45.6 -> 1.45.9
Date: Wed, 30 Dec 2026 08:51:25 +0000
Message-ID: <609342.patch.711966fef832@nixpkgs.nixlore.dev>
In-Reply-To: <609342@nixpkgs.nixlore.dev>
References: <609342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/609342/commits/711966fef8329ec3579843566f1dc4db6cd600ef
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c2b7ea673bc1..bbbd9d3c21b6 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1422,8 +1422,8 @@ in
       "sha256-AaHFaLhBzjTjCCzohGiuMpGnJgmr8OKAJGX4qT48RB4=";
 
   mypy-boto3-workspaces =
-    buildMypyBoto3Package "workspaces" "1.45.6"
-      "sha256-QqjGODDBskrVN4lU+EOxv+fuwbCEZn6ITf9bp4mliVc=";
+    buildMypyBoto3Package "workspaces" "1.45.9"
+      "sha256-8v74z5skVq5tbcbJJwnJu+RRyiF52CKVU7ZUDCTVUc0=";
 
   mypy-boto3-workspaces-web =
     buildMypyBoto3Package "workspaces-web" "1.45.0"
