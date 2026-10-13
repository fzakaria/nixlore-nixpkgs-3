From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.lmdb: 2.3.0 -> 3.1.0
Date: Tue, 13 Oct 2026 17:01:04 +0000
Message-ID: <573689.patch.b2247202bbad@nixpkgs.nixlore.dev>
In-Reply-To: <573689@nixpkgs.nixlore.dev>
References: <573689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573689/commits/b2247202bbadd6c2ec4035cf698e8cdc5d5e5f16
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/lmdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/lmdb/default.nix b/pkgs/development/python-modules/lmdb/default.nix
index 542e3270f874..7fdc24c34af6 100644
--- a/pkgs/development/python-modules/lmdb/default.nix
+++ b/pkgs/development/python-modules/lmdb/default.nix
@@ -11,12 +11,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "lmdb";
-  version = "2.3.0";
+  version = "3.1.0";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-Jg9ENkDuLaPP0FmoQlhlkxn/OcqRLBa/l0jDJAdrnQk=";
+    hash = "sha256-qEXFliRoOhOZt+eCJJjhE1Ckv2rCjItiezwiJc5vLqI=";
   };
 
   build-system = [ setuptools ];
