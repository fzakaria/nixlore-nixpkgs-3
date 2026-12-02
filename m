From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyvcd: 0.5.1 -> 0.5.3
Date: Wed, 02 Dec 2026 10:12:41 +0000
Message-ID: <596534.patch.c8f6bf3bdb16@nixpkgs.nixlore.dev>
In-Reply-To: <596534@nixpkgs.nixlore.dev>
References: <596534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596534/commits/c8f6bf3bdb16ec1e7bdf76c4cd6eb418097bc5dc
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyvcd/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyvcd/default.nix b/pkgs/development/python-modules/pyvcd/default.nix
index c433c1f1c625..61a8ec0d8732 100644
--- a/pkgs/development/python-modules/pyvcd/default.nix
+++ b/pkgs/development/python-modules/pyvcd/default.nix
@@ -8,12 +8,12 @@
 
 buildPythonPackage rec {
   pname = "pyvcd";
-  version = "0.5.1";
+  version = "0.5.3";
   pyproject = true;
 
   src = fetchPypi {
     inherit pname version;
-    hash = "sha256-zSmPXZA4qMuYvUrdvXtFk1Y+MgEElX5wXelJuZOO1/c=";
+    hash = "sha256-4RuFPQTxp5ALCiT7lH9GAaIOkACNAAPnb+4UhGYmYEY=";
   };
 
   build-system = [ uv-build ];
