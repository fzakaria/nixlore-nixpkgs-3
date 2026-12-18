From: "R. Ryantm" <ryantm-bot@ryantm.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 1/3] python3Packages.phart: 2.3.1 -> 2.3.2
Date: Fri, 18 Dec 2026 13:12:54 +0000
Message-ID: <604210.patch.65bedb865fc7@nixpkgs.nixlore.dev>
In-Reply-To: <604210@nixpkgs.nixlore.dev>
References: <604210@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/604210/commits/65bedb865fc7cdfcf986764ccfa4b80d1343ff04
X-GitHub-Login: r-ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20261218131254.u4iWLuI-YxbkSuhFHB7xJ0r6Gq5AjLnLg1VZrz2QIpk@z>

---
 pkgs/development/python-modules/phart/default.nix | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/pkgs/development/python-modules/phart/default.nix b/pkgs/development/python-modules/phart/default.nix
index 2e3c25adc809..2908f89850a5 100644
--- a/pkgs/development/python-modules/phart/default.nix
+++ b/pkgs/development/python-modules/phart/default.nix
@@ -13,11 +13,11 @@
 
 buildPythonPackage (finalAttrs: {
   pname = "phart";
-  version = "2.3.1";
+  version = "2.3.2";
 
   src = fetchPypi {
     inherit (finalAttrs) pname version;
-    hash = "sha256-0FOyHczynv/l4QSHF0zcvma4CDtbvY5k0m9KmfjIZQY=";
+    hash = "sha256-iBl2Gdobo+Xz68b41XvQzfOD/1Js7WDODAxe5gQAd4Q=";
   };
 
   pyproject = true;
