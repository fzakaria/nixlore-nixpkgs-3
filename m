From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 2/3] python3Packages.httpx2: 2.18.1 -> 2.18.3
Date: Sat, 26 Dec 2026 03:15:12 +0000
Message-ID: <607487.patch.663b44697849@nixpkgs.nixlore.dev>
In-Reply-To: <607487@nixpkgs.nixlore.dev>
References: <607487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607487/commits/663b44697849b2841def5afb24210b99990e49ff
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261226031512.B2bupw2FvnjD4Q8Hw6ivyjfrkfEtSAy_NeLcvgZLh1U@z>

Diff: https://github.com/pydantic/httpx2/compare/v2.18.1...v2.18.3

Changelog: https://github.com/pydantic/httpx2/blob/v2.18.3/src/httpx2/CHANGELOG.md
---
 pkgs/development/python-modules/httpx2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/httpx2/default.nix b/pkgs/development/python-modules/httpx2/default.nix
index 307b951e546e..811990cf3423 100644
--- a/pkgs/development/python-modules/httpx2/default.nix
+++ b/pkgs/development/python-modules/httpx2/default.nix
@@ -43,14 +43,14 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "httpx2";
-  version = "2.18.1";
+  version = "2.18.3";
   pyproject = true;
 
   src = fetchFromGitHub {
     owner = "pydantic";
     repo = "httpx2";
     tag = "v${finalAttrs.version}";
-    hash = "sha256-ydotOA0Sh+Me/9RHhA3xgFWVvwG1+P+h7T8lLf2ggYs=";
+    hash = "sha256-GaZJjlQ3fRzO8gx0dDeT9yiYQI1OrSyV4kT7YfQyy0k=";
   };
 
   postPatch = ''
