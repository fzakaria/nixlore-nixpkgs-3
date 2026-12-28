From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.pyexploitdb: 0.3.58 -> 0.3.59
Date: Mon, 28 Dec 2026 02:16:18 +0000
Message-ID: <608302.patch.9d3c2eece39a@nixpkgs.nixlore.dev>
In-Reply-To: <608302@nixpkgs.nixlore.dev>
References: <608302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/608302/commits/9d3c2eece39ab4b4a77595587db2fbb2f1b4c059
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/pyexploitdb/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/pyexploitdb/default.nix b/pkgs/development/python-modules/pyexploitdb/default.nix
index 551f6bca4457..c60b846c9eb9 100644
--- a/pkgs/development/python-modules/pyexploitdb/default.nix
+++ b/pkgs/development/python-modules/pyexploitdb/default.nix
@@ -9,12 +9,12 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "pyexploitdb";
-  version = "0.3.58";
+  version = "0.3.59";
   pyproject = true;
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-sKZ27UNLl88gpEF3r5tniDUHyztVQDJcuumziF0T5sM=";
+    hash = "sha256-SCWTpMTHzWvxArhPEaqDA1HY2iED8b1gTnRzd+M8yog=";
   };
 
   build-system = [ setuptools ];
