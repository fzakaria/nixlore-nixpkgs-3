From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 30/41] python3Packages.mypy-boto3-waf: 1.44.0 -> 1.45.0
Date: Fri, 18 Dec 2026 13:53:26 +0000
Message-ID: <604219.patch.fa9fa0525a13@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/fa9fa0525a1368aaff9b5bc1959529b753ad1150
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 676091225b4b..7e7e0a9c9550 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1386,8 +1386,8 @@ in
       "sha256-dEUQ4BKhV5dF0ulA7QobRfBW7eNmr5qqn75ede5cn+Y=";
 
   mypy-boto3-waf =
-    buildMypyBoto3Package "waf" "1.44.0"
-      "sha256-eMDUErg4LYdN+FA6qgqJnVlDdPCY/EDebQmGpzK+Tng=";
+    buildMypyBoto3Package "waf" "1.45.0"
+      "sha256-+iGc3ELNN0PehZR+DrJsgjpnV8lMGz22wEWwXDSap08=";
 
   mypy-boto3-waf-regional =
     buildMypyBoto3Package "waf-regional" "1.44.0"
