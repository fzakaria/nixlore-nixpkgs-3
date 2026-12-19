From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 051/100] python3Packages.mypy-boto3-workspaces: 1.44.20 -> 1.45.0
Date: Sat, 19 Dec 2026 09:39:54 +0000
Message-ID: <604580.patch.dd66bc4ed287@nixpkgs.nixlore.dev>
In-Reply-To: <604580@nixpkgs.nixlore.dev>
References: <604580@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604580/commits/dd66bc4ed28771f4f52e74efb88eb18b6ed965ae
X-GitHub-Login: tobim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 7617a8eefa6f..587228b9d514 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1422,8 +1422,8 @@ in
       "sha256-AaHFaLhBzjTjCCzohGiuMpGnJgmr8OKAJGX4qT48RB4=";
 
   mypy-boto3-workspaces =
-    buildMypyBoto3Package "workspaces" "1.44.20"
-      "sha256-/ChNQA2OlznNXPY4T7q/g67Q6s9nWTIMbjwcJJA258s=";
+    buildMypyBoto3Package "workspaces" "1.45.0"
+      "sha256-aN8dj0Jzf/bu4jFRsIeHLoi19ElcNG1NkhinwtHjZ/E=";
 
   mypy-boto3-workspaces-web =
     buildMypyBoto3Package "workspaces-web" "1.44.0"
