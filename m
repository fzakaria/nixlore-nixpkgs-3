From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 06/20] pythonPackages.sqlalchemy-utils: fix license
Date: Tue, 13 Nov 2018 21:44:41 +0000
Message-ID: <50328.patch.424ae8ae3a21@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/424ae8ae3a215b70cdc4fd24fa31377dfb7bf5af
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlalchemy-utils/default.nix | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
index 2764af4c8105..76636247a80f 100644
--- a/pkgs/development/python-modules/sqlalchemy-utils/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
@@ -24,6 +24,6 @@ buildPythonPackage rec {
   meta = with lib; {
     homepage = https://github.com/kvesteri/sqlalchemy-utils;
     description = "Various utility functions and datatypes for SQLAlchemy.";
-    license = licenses.bsd;
+    license = licenses.bsd3;
   };
 }
