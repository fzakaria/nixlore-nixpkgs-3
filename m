From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.types-psycopg2: 2.9.21.20260724 -> 2.9.21.20261206
Date: Thu, 26 Feb 2026 10:26:32 +0000
Message-ID: <494317.patch.dff445370d68@nixpkgs.nixlore.dev>
In-Reply-To: <494317@nixpkgs.nixlore.dev>
References: <494317@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494317/commits/dff445370d68043efa2c281b9a09781e939e9061
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/types-psycopg2/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/types-psycopg2/default.nix b/pkgs/development/python-modules/types-psycopg2/default.nix
index 0b5c0640f26d..3c38eab4780b 100644
--- a/pkgs/development/python-modules/types-psycopg2/default.nix
+++ b/pkgs/development/python-modules/types-psycopg2/default.nix
@@ -7,13 +7,13 @@
 
 buildPythonPackage rec {
   pname = "types-psycopg2";
-  version = "2.9.21.20260724";
+  version = "2.9.21.20261206";
   pyproject = true;
 
   src = fetchPypi {
     pname = "types_psycopg2";
     inherit version;
-    hash = "sha256-2zEDHDfegjorIceHy4SDIXT92iqZqLGvZIIG8ZzDL4w=";
+    hash = "sha256-PhWpk4f3HTlcsri2ACKkA7TX4HdEjuMlDM+zgnnw7PM=";
   };
 
   build-system = [ setuptools ];
