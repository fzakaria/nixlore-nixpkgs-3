From: "Ben Sima" <ben@bsima.me>
To: nixpkgs@nixlore.dev
Subject: [PATCH 20/20] pythonPackages.sqlalchemy-utils: Add meta
Date: Tue, 13 Nov 2018 21:44:55 +0000
Message-ID: <50328.patch.a00aa731c1b5@nixpkgs.nixlore.dev>
In-Reply-To: <50328@nixpkgs.nixlore.dev>
References: <50328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50328/commits/a00aa731c1b54d71736952e2af05f19856a30f97
X-GitHub-Login: bsima
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/sqlalchemy-utils/default.nix | 5 +++++
 1 file changed, 5 insertions(+)

diff --git a/pkgs/development/python-modules/sqlalchemy-utils/default.nix b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
index 76636247a80f..aaae1e7bb682 100644
--- a/pkgs/development/python-modules/sqlalchemy-utils/default.nix
+++ b/pkgs/development/python-modules/sqlalchemy-utils/default.nix
@@ -25,5 +25,10 @@ buildPythonPackage rec {
     homepage = https://github.com/kvesteri/sqlalchemy-utils;
     description = "Various utility functions and datatypes for SQLAlchemy.";
     license = licenses.bsd3;
+    longDescription = ''
+      SQLAlchemy-Utils provides custom data types and various utility functions
+      for SQLAlchemy.
+    '';
+    maintainers = [ maintainers.bsima ];
   };
 }
