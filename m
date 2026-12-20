From: =?utf-8?q?Robert_Sch=C3=BCtz?= <nix@dotlambda.de>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.mariadb: fix hash
Date: Sun, 20 Dec 2026 01:21:02 +0000
Message-ID: <604887.patch.dea9e58e0d3c@nixpkgs.nixlore.dev>
In-Reply-To: <604887@nixpkgs.nixlore.dev>
References: <604887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604887/commits/dea9e58e0d3cff471d3a5940cc5c7051fff37e5a
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/mariadb/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/mariadb/default.nix b/pkgs/development/python-modules/mariadb/default.nix
index 8c926b01dd20..73ee9ca4551f 100644
--- a/pkgs/development/python-modules/mariadb/default.nix
+++ b/pkgs/development/python-modules/mariadb/default.nix
@@ -16,7 +16,7 @@ buildPythonPackage rec {
     owner = "mariadb-corporation";
     repo = "mariadb-connector-python";
     tag = "v${version}";
-    hash = "sha256-iFYffZdOaydFeWsHktc8PVr1njxT504ToL2SVCWgPGU=";
+    hash = "sha256-lTn5HRlS5B4h0B4vW0z1ngUGGV/BoPKhdClrQ+wsgYA=";
   };
 
   build-system = [ setuptools ];
