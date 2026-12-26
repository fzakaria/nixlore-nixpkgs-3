From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/1] python3Packages.aistore: 1.26.0 -> 2.2.0
Date: Sat, 26 Dec 2026 14:49:52 +0000
Message-ID: <607660.patch.b55855cf419f@nixpkgs.nixlore.dev>
In-Reply-To: <607660@nixpkgs.nixlore.dev>
References: <607660@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/607660/commits/b55855cf419fc58fff2efcfe914b9ea0e1cc5b13
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 pkgs/development/python-modules/aistore/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/aistore/default.nix b/pkgs/development/python-modules/aistore/default.nix
index c1935cce94db..96e9d4749c3d 100644
--- a/pkgs/development/python-modules/aistore/default.nix
+++ b/pkgs/development/python-modules/aistore/default.nix
@@ -42,13 +42,13 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "aistore";
-  version = "1.26.0";
+  version = "2.2.0";
   pyproject = true;
 
   # Tags on GitHub do not match
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-eTbWh6ItlELF57ilQ8wOJ5A1PmX8c0suV8ms2Zh73GM=";
+    hash = "sha256-tThktvEY8CtIM7OBvS2Ksh3hAxZq6aRSZ9u27u6BfRY=";
   };
 
   pythonRelaxDeps = [ "xxhash" ];
