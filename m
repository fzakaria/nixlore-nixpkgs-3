From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.berkeleydb: 18.1.18 -> 18.1.23
Date: Fri, 27 Nov 2026 13:30:04 +0000
Message-ID: <594094.patch.b5ad8f117008@nixpkgs.nixlore.dev>
In-Reply-To: <594094@nixpkgs.nixlore.dev>
References: <594094@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/594094/commits/b5ad8f117008207a3ce8aa426fb36ecb14149d14
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/berkeleydb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/berkeleydb/default.nix b/pkgs/development/python-modules/berkeleydb/default.nix
index bb6a90b3c572..0703a0a6f357 100644
--- a/pkgs/development/python-modules/berkeleydb/default.nix
+++ b/pkgs/development/python-modules/berkeleydb/default.nix
@@ -10,12 +10,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "berkeleydb";
-  version = "18.1.18";
+  version = "18.1.23";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-8hdPLI/eEMZWaObz7ZjsrAAGXPMIkgFD9lCjNmVN6ls=";
+    hash = "sha256-YWcEjCjE2FIy7zqekbibnIawAA10ZRks5Fq4Rv0I8bk=";
   };
 
   build-system = [ setuptools ];
