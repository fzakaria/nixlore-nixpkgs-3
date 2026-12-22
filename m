From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 4/5] python3Packages.mypy-boto3-workspaces: 1.45.0 -> 1.45.6
Date: Tue, 22 Dec 2026 16:43:04 +0000
Message-ID: <606026.patch.73a0b01a403e@nixpkgs.nixlore.dev>
In-Reply-To: <606026@nixpkgs.nixlore.dev>
References: <606026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/606026/commits/73a0b01a403e17bc2c416f234cf7214536435a87
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index c068292b4f82..be42f57ebb04 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1422,8 +1422,8 @@ in
       "sha256-AaHFaLhBzjTjCCzohGiuMpGnJgmr8OKAJGX4qT48RB4=";
 
   mypy-boto3-workspaces =
-    buildMypyBoto3Package "workspaces" "1.45.0"
-      "sha256-aN8dj0Jzf/bu4jFRsIeHLoi19ElcNG1NkhinwtHjZ/E=";
+    buildMypyBoto3Package "workspaces" "1.45.6"
+      "sha256-QqjGODDBskrVN4lU+EOxv+fuwbCEZn6ITf9bp4mliVc=";
 
   mypy-boto3-workspaces-web =
     buildMypyBoto3Package "workspaces-web" "1.45.0"
