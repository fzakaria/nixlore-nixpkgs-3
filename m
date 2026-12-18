From: "Fabian Affolter" <mail@fabian-affolter.ch>
To: nixpkgs@nixlore.dev
Subject: [PATCH 26/41] python3Packages.mypy-boto3-translate: 1.44.0 -> 1.45.0
Date: Fri, 18 Dec 2026 13:53:22 +0000
Message-ID: <604219.patch.a649a02ae4f0@nixpkgs.nixlore.dev>
In-Reply-To: <604219@nixpkgs.nixlore.dev>
References: <604219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604219/commits/a649a02ae4f058288bf98992b29ef5ab29d1db2e
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mypy-boto3/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/mypy-boto3/default.nix b/pkgs/development/python-modules/mypy-boto3/default.nix
index 2c64e3cafffc..4aa2b3b62ca7 100644
--- a/pkgs/development/python-modules/mypy-boto3/default.nix
+++ b/pkgs/development/python-modules/mypy-boto3/default.nix
@@ -1370,8 +1370,8 @@ in
       "sha256-DO+9KrgysQ6ek4gL87UAtGkiNchX73vaPmOmMZgplVI=";
 
   mypy-boto3-translate =
-    buildMypyBoto3Package "translate" "1.44.0"
-      "sha256-rcRzEZEQQohSb2P15jKFxDCIUTt7MASv1PmKwQsN6t0=";
+    buildMypyBoto3Package "translate" "1.45.0"
+      "sha256-u0NGpymw8CagSZ5/UIOnI4NoDPNdsQDRCBn9yBiidws=";
 
   mypy-boto3-verifiedpermissions =
     buildMypyBoto3Package "verifiedpermissions" "1.44.0"
