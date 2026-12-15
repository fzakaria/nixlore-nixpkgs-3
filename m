From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 036/100] python3Packages.mypy-boto3-dms: 1.44.0 -> 1.45.0
Date: Tue, 15 Dec 2026 10:09:35 +0000
Message-ID: <602713.patch.e19dfc17bbf5@nixpkgs.nixlore.dev>
In-Reply-To: <602713@nixpkgs.nixlore.dev>
References: <602713@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/602713/commits/e19dfc17bbf5a4c76771aea706324ac89c68914c
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index fdf874f9ef57..366743bd6ea7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -411,8 +411,8 @@ in
       "sha256-XJF0flSP86iVLIzZSKxuYZXooRXLKPJaKCKaxRBKvDk=";
 
   mypy-boto3-dms =
-    buildMypyBoto3Package "dms" "1.44.0"
-      "sha256-b+SPfOsgHCAF69YkfHDlAsWy40kDjVk8HRfEwz4Gjj0=";
+    buildMypyBoto3Package "dms" "1.45.0"
+      "sha256-/z+8cdNG8A6Hlu0wnbo94Qk0VYyzuTSWhOzD2phcoUI=";
 
   mypy-boto3-docdb =
     buildMypyBoto3Package "docdb" "1.44.3"
